[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
param(
  [Parameter(Mandatory = $true)]
  [ValidateSet('Pause', 'Resume')]
  [string]$Action
)

$ErrorActionPreference = 'Stop'
$taskPath = [string][char]92
$targets = @(
  @{ Name = 'IDXTrade-E2E-OfficialOpen'; ExpectedAction = 'run_official_open_pinned.ps1' },
  @{ Name = 'IDXTrade-E2E-Paper'; ExpectedAction = 'run_e2e_paper_scheduled_v2.py' },
  @{ Name = 'IDXTrade-GitHub-Cloud-Dispatch-Watchdog'; ExpectedAction = 'watchdog.cmd' }
)

# Resolve and validate every target before changing any task.
$resolved = foreach ($target in $targets) {
  $task = Get-ScheduledTask -TaskName $target.Name -TaskPath $taskPath -ErrorAction Stop
  $actionText = ($task.Actions | ForEach-Object {
    @($_.Execute, $_.Arguments, $_.WorkingDirectory) -join ' '
  }) -join ' || '
  if ($actionText -notlike "*$($target.ExpectedAction)*") {
    throw "TASK_ACTION_IDENTITY_MISMATCH:$($target.Name)"
  }
  [pscustomobject]@{
    Name = $target.Name
    State = $task.State.ToString()
    StartWhenAvailable = [bool]$task.Settings.StartWhenAvailable
    HasLogonTrigger = [bool]@($task.Triggers | Where-Object {
      $_.CimClass.CimClassName -eq 'MSFT_TaskLogonTrigger'
    }).Count
  }
}

foreach ($task in $resolved) {
  if ($Action -eq 'Pause') {
    if ($task.State -eq 'Disabled') {
      Write-Output "ALREADY_DISABLED $($task.Name)"
      continue
    }
    if ($PSCmdlet.ShouldProcess("\$($task.Name)", 'Disable scheduled task')) {
      Disable-ScheduledTask -TaskName $task.Name -TaskPath $taskPath -ErrorAction Stop | Out-Null
      $after = Get-ScheduledTask -TaskName $task.Name -TaskPath $taskPath -ErrorAction Stop
      if ($after.State.ToString() -ne 'Disabled') {
        throw "TASK_DISABLE_VERIFICATION_FAILED:$($task.Name)"
      }
      Write-Output "VERIFIED_DISABLED $($task.Name)"
    } else {
      Write-Output "WOULD_DISABLE $($task.Name)"
    }
    continue
  }

  if ($task.State -ne 'Disabled') {
    Write-Output "ALREADY_ENABLED $($task.Name)"
    continue
  }
  if ($task.StartWhenAvailable -or $task.HasLogonTrigger) {
    throw "TASK_REACTIVATION_REQUIRES_SCHEDULE_REVIEW:$($task.Name)"
  }
  if ($PSCmdlet.ShouldProcess("\$($task.Name)", 'Enable scheduled task')) {
    Enable-ScheduledTask -TaskName $task.Name -TaskPath $taskPath -ErrorAction Stop | Out-Null
    $after = Get-ScheduledTask -TaskName $task.Name -TaskPath $taskPath -ErrorAction Stop
    if ($after.State.ToString() -eq 'Disabled') {
      throw "TASK_ENABLE_VERIFICATION_FAILED:$($task.Name)"
    }
    Write-Output "VERIFIED_ENABLED $($task.Name)"
  } else {
    Write-Output "WOULD_ENABLE $($task.Name)"
  }
}
