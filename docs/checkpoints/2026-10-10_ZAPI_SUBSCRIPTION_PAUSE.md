# ZAPI subscription pause and safe capture preservation

Date: 2026-10-10 (Asia/Jakarta)

Repository baseline: `origin/main` at `6dfc3d234fdc053e923bf4c5a6eb608e9a681d25`

Control marker: GitHub repository variable `IDX_TRADE_ZAPI_CAPTURE_STATUS=PAUSED_BY_USER`; `IDX_TRADE_ZAPI_CAPTURE_PAUSED_AT_UTC=2026-10-10T08:46:59Z`.

## Scope and safety

This is a temporary user-requested pause, not a provider outage or a successful capture. No ZAPI, R2, IDX, or Stockbit provider call was made for this pause. No R2 objects, secrets, credentials, lifecycle policy, data, alpha/Decision contracts, or trading behavior were changed. The ZAPI secret and local credential were not read, rotated, or deleted. No Cloudflare version was deployed or changed.

The repository marker is informational; enforcement is by disabled GitHub workflows and Windows tasks. A disabled workflow/task must not be reported as a successful capture. Any UI/status summary should say `PAUSED_BY_USER`.

## Acquisition lanes

| Lane | ZAPI relationship | Pause state | Prospective impact |
|---|---|---|---|
| Stockbit Stream prospective archive | Direct ZAPI client; ZAPI credential is required. | GitHub workflow 339091263 disabled. | No new pre-open, midday, or after-close stream archives (08:47, 12:07, 16:47 WIB daily). Existing R2 objects are retained. |
| Stockbit Intraday cloud production | Direct ZAPI retrieval; the workflow passes `ZAPI_API_KEY`. | GitHub workflow 343108955 disabled. Local fallback task was already disabled. | No new 18:30/19:30/20:30 WIB intraday captures. Existing archives remain. |
| Official Open cloud archive | IDX-first producer with ZAPI secondary transport; the workflow passes the credential, so fallback can spend. | GitHub workflow 342581601 and local task `IDXTrade-E2E-OfficialOpen` disabled. | No new cloud/local Official Open archives while paused. This deliberately pauses the mixed transport lane rather than risk a paid ZAPI fallback. |
| E2E Paper orchestration | The pinned CA collector calls ZAPI raw transport; it is part of scheduled PREOPEN_CA/PREOPEN/POST_EOD orchestration. | GitHub workflow 342823839 and local task `IDXTrade-E2E-Paper` disabled. | No new cloud/local E2E/CA prospective cycles; dependent downstream paper stages will not receive new observations. No backfill is authorized. |
| ZAPI CA capability probe and dividend audit | ZAPI-specific probes/audits; not core capture. | Workflow IDs 346307011 and 339108814 disabled. | No prospective provider probes/audit acquisition. |
| Forward EOD / independent IDX path | No ZAPI credential or call found in the scheduled Forward EOD entrypoint. | `IDXTrade-ForwardEOD` remains enabled. | Independent EOD processing continues; it may later lack the paused stream/intraday/Official Open/CA inputs. |
| R2 smoke and retention workflows | No ZAPI dependency; manual maintenance/test actions, not scheduled acquisition. | Left unchanged. | Existing data and retention configuration remain untouched. |

The Windows GitHub/cloud dispatch watchdog covers E2E, Official Open, and Stockbit Intraday recovery slots. It is disabled with the two E2E local tasks so it cannot re-dispatch a paused lane. Independent Forward EOD processing was left enabled.

## Effective state and remaining blocker

GitHub Actions readback shows all six listed ZAPI-capable workflows in `disabled_manually` state; a post-change query found no in-progress runs for Stream, Intraday, Official Open, or E2E. The GitHub Actions secret `ZAPI_API_KEY` remains present and unchanged.

Cloudflare readback (`wrangler deployments list`) shows production Worker `idx-trade-github-scheduler-v1` still at 100% on version `322b598b-192b-4335-99fb-68b5b194f635`, the retained observe-only rollback version. The later active candidate was not promoted. Cloudflare schedules and runtime were not mutated; with the capture workflow disabled, Cloudflare cannot start the paused Intraday workflow. The local pause must not change `RECOVERY_ALLOWED_SLOTS` or trigger a new Worker version.

Windows Task Scheduler initially returned `Access is denied` without elevation. After the normal UAC elevation, a fresh readback confirmed these exact tasks are `Disabled`:

- `IDXTrade-E2E-OfficialOpen`.
- `IDXTrade-E2E-Paper`.
- `IDXTrade-GitHub-Cloud-Dispatch-Watchdog`.

The local Stockbit Intraday fallback `IDX-Trade Stockbit Intraday Daily` was already `Disabled` before this change and remains so. The seven expired Cloudflare one-shot/rehearsal tasks were also already `Disabled` and remain unchanged. `IDXTrade-ForwardEOD` remains `Ready`.

All three newly disabled Windows tasks have `StartWhenAvailable=true`; Official Open and the watchdog also have logon triggers. Consequently, simple re-enabling can trigger catch-up work. The pause script refuses `Resume` while any such setting is present. This pause changed only each task's enabled state; it did not edit triggers or task definitions.

The local E2E runtime's configured CA-capture script was hash-checked against its external runtime config (`6699a8e1af260c70fd70a0ef74611b18a2049568789651621063e13821516ec3`) and is the ZAPI raw-transport collector. The local Official Open task uses the pinned `32eaaa8e` checkout, whose transport adapter admits ZAPI fallback. These checks confirm that the disabled local tasks are genuinely ZAPI-dependent, not merely named similarly.

## Offline verification

- `python -m pytest -q tests/test_github_schedule_watchdog.py tests/test_github_schedule_watchdog_v2.py` — 42 passed.
- `node --test ./infra/cloudflare_github_scheduler/test/dispatch-mode.test.mjs ./infra/cloudflare_github_scheduler/test/dispatch-lifecycle.test.mjs` — 13 passed, including observe-only zero-dispatch coverage.
- `set_zapi_capture_pause_windows.ps1 -Action Pause -WhatIf` — task targets/action identities validated; all three already disabled.
- `set_zapi_capture_pause_windows.ps1 -Action Resume -WhatIf` — fail-closed `TASK_REACTIVATION_REQUIRES_SCHEDULE_REVIEW`; no task was enabled.
- GitHub Actions state and in-progress-run checks, Windows Task Scheduler state, and current Cloudflare deployment were read back after pausing.

No test or verification invoked a market-data provider, wrote R2, or accessed protected predictive outcomes.

## Windows task controls

Run from an elevated PowerShell in the repository checkout. `-WhatIf` is the offline, non-mutating preflight; the script validates the exact task actions before changing any task. The script only targets the three named E2E/watchdog tasks.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\set_zapi_capture_pause_windows.ps1 -Action Pause -WhatIf
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\set_zapi_capture_pause_windows.ps1 -Action Pause -Confirm:$false
Get-ScheduledTask -TaskName IDXTrade-E2E-OfficialOpen,IDXTrade-E2E-Paper,IDXTrade-GitHub-Cloud-Dispatch-Watchdog |
  Select-Object TaskName,TaskPath,State
```

The pause is complete only when each task reads `Disabled`. Do not stop the Windows Task Scheduler service or change unrelated task definitions. The pause `-WhatIf` path was exercised offline. The resume dry run fails closed on the current catch-up/logon settings and re-enabled nothing.

## Reactivation procedure

Reactivation requires an owner decision after the semester; it is not automatic. Restore/confirm a valid ZAPI Pro subscription and current credential first. Update GitHub `ZAPI_API_KEY` and the local user-level `ZAPI_API_KEY` only through their secret stores; never print the value. Keep the existing R2 and Stockbit HMAC credentials unchanged.

1. Run the offline regression suites above and verify the intended capture windows and destination prefixes against the current `origin/main` definitions.
2. For each wanted GitHub lane only, re-enable its exact workflow ID: 339091263 (Stream), 343108955 (Intraday), 342581601 (Official Open), 342823839 (E2E), and only if needed 346307011/339108814 (research probes). Do not enable all by default.
3. Set the informational repository marker to `ACTIVE` only after the owner authorizes capture: `gh variable set IDX_TRADE_ZAPI_CAPTURE_STATUS --body ACTIVE --repo samindriano/idx-trade`. Update or remove the pause timestamp as an audit decision; do not alter secrets to mark pause.
4. By default, keep all three Windows tasks disabled and resume only the selected GitHub schedule(s). Before intentionally returning to local E2E/Official Open/watchdog scheduling, set `StartWhenAvailable` false, remove any logon trigger, and confirm the next run is a future intended slot. The local resume helper refuses while either catch-up setting remains.
5. Keep `IDX-Trade Stockbit Intraday Daily` disabled when the GitHub/cloud Intraday route is used. Never arm local and cloud intraday writers together without a separately reviewed single-writer plan.
6. Cloudflare remains observe-only on version `322b598b`. Resuming the Cloudflare recovery controller requires a separate current readiness review and explicit activation; this procedure does not deploy/promote a Worker or alter the 2030 scope.
7. After the first owner-authorized capture, verify workflow run provenance, canonical completion/manifest, expected session/slot, R2 object integrity, and no duplicate writer before calling the lane resumed. Missing observations during the pause are prospective gaps; do not backfill them.

Local task reactivation command, after authorization and credential validation:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\set_zapi_capture_pause_windows.ps1 -Action Resume -WhatIf
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\set_zapi_capture_pause_windows.ps1 -Action Resume -Confirm:$false
```

On the current task definitions that `Resume` command is expected to stop with `TASK_REACTIVATION_REQUIRES_SCHEDULE_REVIEW`; that is intentional, not an error to bypass.

Do not execute provider calls, R2 writes, scheduler reactivation, or Worker activation as part of the offline preflight.
