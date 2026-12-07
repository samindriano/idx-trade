# IDX — Repository-Wide Team Status

Last coordinated update: 2026-12-08 Asia/Jakarta
Canonical location: `main:coordination/TEAM_STATUS.md`

## Authority

This is the single live cross-chat coordination ledger for `samindriano/idx-trade`.

- The canonical copy is always `origin/main:coordination/TEAM_STATUS.md`.
- Branch-local checkpoints/specs remain authoritative for scientific contracts and frozen gates.
- This file tracks current ownership, state, progress, and next actions. Historical experiments belong in checkpoints, tombstones, PR history, and archive tags.
- Before material work, read this file, inspect the controlling checkpoint, and avoid duplicating another `ACTIVE` scope.
- Coordination-only commits directly to `main` are permitted only for this file. Implementation and research changes stay on their own branches.

Current project statuses: `ACTIVE`, `WAITING`, `BLOCKED`, `DONE`, `PARKED`, `ARCHIVED`.
Scientific and integrity verdicts: `PASS`, `FAIL`, `UNKNOWN`.

## Repository baseline after Hygiene V2

Repository Hygiene V2 completed on 2026-08-22.

- Before cleanup: **274** remote branches.
- Retained live branches: **50**.
- Removed remote branches: **224**.
- Exact historical heads preserved as archive tags: **45**.
- Tombstone/redundant branch removals: **179**.
- Cleanup used one atomic remote ref transaction.
- Authorized plan SHA-256: `40c3c21e565fa61344ba55675e67d564fc680a016a7729b0e28e768b4f0bbd8f`.
- Deletion-plan tag: `archive/hygiene-v2/deletion-plan-40c3c21e565fa613`.

Do not recreate historical experiment branches merely for convenience. Recover exact old code from an archive tag when needed; otherwise use the durable tombstone/checkpoint conclusion.

Capture/runtime terminology is governed by `docs/repository_hygiene/CAPTURE_RUNTIME_REGISTRY_V1.md`. The canonical capture families are Official Open, EOD Market, Corporate Actions, Stockbit Stream, and Stockbit Intraday. Derived sidecars are not separate collectors.

## Canonical capture surface

| Family | Role | Runtime |
|---|---|---|
| Official Open Capture | Execution-grade next-session `OpenPrice`. | GitHub Actions → private R2. |
| EOD Market Capture | One post-close Stock EOD/OHLCV and market/index context transaction. | E2E POST_EOD cloud path. |
| Corporate Action Capture | Prospective CA evidence for accounting and execution continuity. | Integrated with the E2E path. |
| Stockbit Stream Capture | Prospective market-context archive. | GitHub Actions → private R2. |
| Stockbit Intraday Capture | Post-close intraday reconstruction/capture. | Cloud migration with local fallback retained. |

Foreign flow, reliability/uncertainty, price/trend state, scoring, Decision,
Sizing, Execution, and PaperState are derived or consumer layers, not additional
capture systems.

## Current critical path

| Lane | Status | Progress / blocker | Next |
|---|---|---|---|
| V4-X1 Clean alpha | `DONE` | Alpha science is frozen. | Keep it unchanged during downstream engineering. |
| Research Integrity / Data QA Gate V1 | `BLOCKED` | Population completeness and historical as-of authority remain unknown; admission and closure cannot proceed. | Obtain one authoritative population-wide source contract. |
| EOD Market Capture + prospective V4-X1 scoring | `ACTIVE` | User pause disables the cloud E2E POST_EOD capture; independent local `IDXTrade-ForwardEOD` processing remains enabled and no ZAPI dependency was found in its entrypoint. | Continue only on available inputs; resume capture on a future genuine session, with no backfill. |
| 100-session prospective alpha evaluation | `BLOCKED` | Frozen access science is in place, but real production evidence is 2/100 and the admitted inventory/target attestation is unavailable. | Complete the separate pre-access closure; do not open protected outcomes. |
| Decision policy | `DONE` | Decision V2 is the incumbent; decision research is closed. | Do not reopen tuning without explicit reprioritization. |
| Sizing, Execution, and CA-aware paper foundations | `DONE` | Frozen foundations are retained; unsupported structural CA remains fail-closed. | Use the retained foundations in the E2E path. |
| E2E Baseline Paper V1 integration | `PARKED` | The user-requested ZAPI pause stops scheduled E2E/Official Open acquisition; frozen Decision, sizing, execution, and paper contracts are unchanged. | Resume only after credential checks and review of missed-trigger safety; no backfill. |
| E2E Paper cloud-first orchestration | `PARKED` | GitHub E2E/Official Open workflows and the local E2E/Official Open tasks are disabled; data and credentials are preserved. | Re-enable only the selected lanes after the owner resumes ZAPI and validates current inputs. |
| Cloudflare production readiness | `WAITING` | Live production remains Version `322b598b` at 100% observe-only; the Windows V1 recovery watchdog is now disabled for the user pause. | Preserve observe-only state; any later recovery activation requires a separate readiness review. |
| GitHub Actions cost optimization | `WAITING` | Normal-CI optimization is integrated; representative scheduled production measurements are pending. | Measure the next representative scheduled runs. |
| Stockbit Intraday cloud migration | `PARKED` | The ZAPI-backed cloud production workflow is disabled; the Windows fallback was already disabled. Non-provider tests remain available. | Resume only after the owner decision and single-writer review. |
| Repository cleanup and history compaction | `WAITING` | The IDX README and roadmap cover investment research and systematic trading. The roadmap retains promising work and closed results with source links. | Owner decision on replacing the ancestry of `main` and handling open PRs. |
| Capture/runtime repository hygiene V3 | `DONE` | All 18 planned branch removals and four exact archive-tag targets were verified on GitHub on 2026-12-02. | Use the archive tags for forensic recovery. |
| Repository Orchestra policy | `DONE` | PR #128 was squash-merged to `main` at `3413c6f5`; MAIN/root is GPT-6.1 Sol High and configured `default`, `explorer`, and `worker` roles remain GPT-6 Luna XHigh. | Keep the root/worker split; no follow-up is currently required. |

## Always-on operational lanes

| Lane | Status | Progress / blocker | Next |
|---|---|---|---|
| Official Open Capture | `PARKED` | GitHub cloud capture and the local task are disabled because the mixed transport path can call ZAPI; existing R2 evidence is retained. | Resume only after the owner decision and credential/input checks. |
| Stockbit Stream Capture | `PARKED` | ZAPI-backed GitHub schedule and manual dispatch are disabled; existing R2 evidence is retained. | Resume only after the owner decision and credential checks. |
| Stockbit Intraday Capture | `PARKED` | ZAPI-backed cloud schedule is disabled; the Windows fallback was already disabled. | Resume only after the owner decision and a single-writer check. |
| EOD Market Capture | `PARKED` | Cloud POST_EOD capture is part of the paused E2E schedule; independent local ForwardEOD processing remains enabled. | Resume capture on a future genuine session; do not backfill. |
| Corporate Action Capture | `PARKED` | Scheduled CA acquisition is integrated with the paused E2E path; existing evidence is retained. | Resume only after credentials and the CA source path are revalidated. |
| ZAPI-dependent acquisition pause | `DONE` | Repository marker is `PAUSED_BY_USER`; ZAPI workflows and the local E2E/Official Open/dispatch watchdog tasks are disabled, with data and credentials preserved. | Keep paused until the owner resumes; begin with future observations only. |
| Legacy Forward Open scaffold | `PARKED` | Superseded and retained only for exact historical recovery. | Archive the exact head, then remove only the live branch ref when authorized. |
| Frontend monitoring | `PARKED` | Viewer/operations surface only. | Preserve historical model, score, and hover visibility. |

## Parallel retained research and data lanes

These lanes may continue independently but must not silently change frozen V4-X1 or Decision V2.

| Lane | Status | Progress / blocker | Next |
|---|---|---|---|
| Financial PIT / representation | `PARKED` | Retained challenger work is not part of the baseline. | Resume only as a separately scoped challenger. |
| Foreign flow | `ACTIVE` | Outcome-blind behavioral-forensics challenger is active. | Continue within its separate artifact and no-outcome boundary. |
| Price/trend state | `PARKED` | Derived sidecar/challenger only. | Resume only after explicit reprioritization. |
| Reliability / uncertainty | `WAITING` | Forward sidecar evidence is retained; it is not an alpha or Decision input by default. | Wait for a separately scoped review. |
| Historical/open/price-basis remediation | `PARKED` | Historical evidence only. | Do not revive rejected approximate executable sources. |
| Personal KSEI | `PARKED` | Private observation/reconciliation design only. | Resume only with a separately approved authenticated task. |
| HSC ownership and filing publication | `DONE` | Replayed the November HSC announcement (383 codes, 300 marked new) from two public copies. Recovered issuer release evidence for two BBCA periods and replayed three TGRA filing announcements. | Bounded source audit completed on 2026-12-05. Continuous HSC history and TGRA attachment-byte validation remain open. |
| Investment model temporal prototype | `DONE` | Completed reproducible six-month walk-forward ranking and dividend-yield diagnostic on an isolated branch. | Keep the simple fundamental score as the reference. Routing results differ across samples. Dividend yield merits a longer independent test before selection. |
| Investment fundamental baseline | `DONE` | Frozen equal-weight research score with a dated 0-10 display and standalone validation. | Historical baskets trail the sector benchmark in both archives. Use the score as a research reference; hold dividend yield for separate evaluation. |
| Investment baseline snapshot refresh | `DONE` | Scored 149 of 151 previous-cohort names using matched public financial filings and activity through 2026-12-04. | Delivered dated Top 20 and full evidence locally. The ranking covers the previous cohort. |
| Investment preference ranking | `DONE` | Added the fixed-weight investment score in the research branch and reranked 116 names as of 2026-12-04. | Use the dated preference shortlist for research. Historical portfolio performance of the new model is still untested. |
| Investment corporate-action and long-horizon review | `DONE` | Reconciled split dividend basis and reviewed the 4 December shortlist and archived cohort results. The exported estimate bypasses the payout and exit valuation scenario. The five-year backtest uses two overlapping cohorts and omits today's screens. | Rework before adoption. Use the audited continuing-operations values for ADRO and match backtest rules to the published ranking. |
| Investment durability challenger | `DONE` | Local research commit `407afc64`. Replayed 420 verified trading sessions. The challenger scored 37 live names and trailed the incumbent at 3 and 5 years with the same share of large losses. USD translation remains outside the score. | Retain the incumbent and the durability checks as a review aid. |
| OJK and IDX transparency portal acquisition | `PARKED` | The user paused portal acquisition after confirming the official portal address and encountering an access issue. | Resume when requested. |
| Direct IDX research data acquisition | `DONE` | Local commit `4d4b872d` downloads published documents from BEI and validates archived EOD and filing listings. Verified live HSC, free float, and ARNA XBRL downloads, a 944-row EOD replay, and 9,680 FY2025 attachment records. | Use for research document and archive intake. Automated market feed access remains outside this scope. |
| Reverse API Engineer IDX capture | `DONE` | Upstream v0.17.0 run `529ff2d26fb6` verified 944 stock-summary rows. Local branch `codex/idx-public-exports` at `b929f780` adds a verified CLI for stock and index summaries, security directory, filing metadata, and disclosures. KSEI supplement verifies the RDTX split and six dividend schedules. | Evidence: `~/.codex/rae-idx-20261206-evidence/source_inventory.json`. Historical corporate-action coverage and intraday data remain unverified. |
| Research EOD price archive coverage | `DONE` | Standalone Yahoo EOD research dataset gained 130,714 validated bars, reaching 1,052,759/1,067,937 traded ticker-sessions (98.58%) and 826/826 on 2026-12-04. Reverse API Engineer run `299f57da4cac` cross-checked TradingView and Yahoo and observed Investing.com HTTP 403. | Results in `~/.codex/idx-price-coverage-20261206/coverage.json`. Historic Yahoo gaps retained and documented. |
| Research EOD gaps and foreign flow | `DONE` | All 15,178 Yahoo gaps had IDX regular volume. Verified raw OHLCV for 10,116 gaps, leaving 5,062 with HLCV and unverified open. Cross-source OHLCV coverage 99.53%. Separate official foreign-flow extension adds 75,731 bars for 79 sessions through 2026-12-04. | See `~/.codex/idx-eod-recovery-20261206/results_final.json`. Yahoo price basis and IDX raw recovery are separate. |
| Isolated pre-admission alpha research | `ACTIVE` | Branch `codex/alpha-available-data-20260919` is conducting target-free source/PIT, provenance, robustness, and mechanism audits; current market-context audit is structural-only and source-admission-blocked. | Continue only in the isolated lane; do not touch V4-X1, Decision V2, canonical data, protected outcomes, capture/runtime, cloud, or production. |
| Local data-mining progress board | `ACTIVE` | Local board at `http://127.0.0.1:8874` (Task Scheduler, always on) tracks 46 data targets with fixed final targets, a change log, and agent briefs; all 56 targets were measured on 2026-12-08 and the market window was extended to 2 Jan 2020-4 Dec 2026 (1,670 sessions, exact IDX probe). Local-only repo `~/.codex/idx-progress-dashboard` commit `bfe059c`. | Workers write `~/.codex/idx-data-mining/<id>/coverage.json`; see `TARGET_REVIEW.md` there. Credit rating and ESG are parked; no research artifact, frozen science, or canonical dataset is changed. |

## Technical anchors

The tables above are the primary view. Exact references remain here for review and forensic routing.

- **V4-X1 Clean alpha:** `research/idx-v4-x1-clean-historical-oos-replay-v1`; `research/idx-v4-x1-clean-phase-b-final-refit-prep-v1`.
- **Research Integrity / Data QA:** PR #103 `audit/research-integrity-data-qa-gate-v1@a1096aa1`; PR #108 `data/ca-aware-feature-basis-remediation-v1@c14e00e6b432705babe5e140b802b82031d7b880`; controlling V16 external manifest `3ff25d77dd1d2d85d1ff7526fcef90525dfe60afed026f4c2738b8bfb2a57030`; V17 external manifest `8d2139c9388c6b94c4131ca692f0de3add433c294e4a7b20f2db6d7f22b106e8`.
- **EOD/scoring:** historical baseline lineage `integration/idx-e2e-baseline-paper-v1@043003ee`; superseded `data/market-index-forward-eod-v1-monitoring` remains forensic only.
- **100-session evaluation:** `research/idx-forward-evaluation-protocol-v1`; `codex/idx-forward-100-evaluator-v1`; `research/idx-v4-x1-prospective-evaluation-protocol-v1`; PR #89 `ops/v4-x1-preaccess-artifact-completion-v1@1c4c6d17`.
- **Decision:** `research/idx-decision-v2-minimal-implementation-v1`; `research/idx-decision-economic-comparison-v1`; final closure `audit/idx-decision-v4-refill-decoupling-result-v1`.
- **Sizing/Execution/CA:** `integration/forward-ca-attestation-v1`; `data/idx-v4-corporate-action-continuity-gate-v1`; `integration/idx-v4-ca-target-continuity-bridge-v1`.
- **E2E cloud:** `.github/workflows/e2e-paper-cloud-orchestration.yml`; production remains unchanged until the repin PR is merged; recertified candidate runtime `045e25a19d9f71170d2c863e768102937e59ad73`; input bridge `ops/e2e-paper-cloud-input-provisioning-v1@13cd07af`; isolated v2 namespace `e2e-paper-v2/045e25a1/inputs/manifest.json@f23f45d8b48d386b6755cd272c5c013c04b2c9ee5df0d35473585f878afb2762`.
- **Cloudflare:** PR #122 `codex/cloud-runtime-recovery-integration-v1@e03893f344c188ae82856bd833c7aa1614f246eb`; final checkpoint `docs/checkpoints/2026-09-08_CLOUDFLARE_VERSION_BYTE_ATTESTATION_V2_FINAL_REWORK.md`.
- **Cost optimization:** `main@898864b4a8934877dc81086403a2a1068f7a6566`; `docs/checkpoints/ACTIONS_COST_OPTIMIZATION_V1_POST_RESET_MEASUREMENT.md`.
- **Stockbit Intraday:** `.github/workflows/stockbit-intraday-cloud-production.yml`; activation baseline `53767b2b`; PR #95 implementation and PR #105 schedule.
- **Repository hygiene:** PR #94 `ab285091ba5e757a21501e389e5456d37ad43949`; apply contract `docs/repository_hygiene/CAPTURE_RUNTIME_HYGIENE_V3_APPLY.md`.

## Binding evidence and boundaries

- **Research Integrity:** public IDX/KSEI/OJK/issuer/ZAPI evidence remains discovery/event-level; `SOURCE_CONTRACT_REQUIRES_VENDOR_ACCESS` is the technical boundary, and ZAPI is `DISCOVERY_ROUTER_ONLY_NOT_TRANSITION_AUTHORITY`. The controlling V16 population is 412 source rows / 387 economic events / 163 exact-resolved / 178 unresolved / 46 proven non-basis / 27 proven linkages. V17 changes the resolved/unresolved split to 167/174 while preserving V16. Population completeness and historical as-of authority remain `UNKNOWN`; the technical feasibility result is `NO_CERTIFIABLE_SCOPE_CURRENTLY`, and no same-science certifiable subset is established.
- **Prospective evaluation:** real production score evidence and the runtime counter remain `2/100`; the canonical admitted inventory and sealed target attestation are `NOT_AVAILABLE`, while official schedule/code pins are `READY`. Protected preflight remains blocked.
- **E2E scheduling:** PREOPEN_CA is 08:30/08:45/08:55 WIB, PREOPEN is 09:03/09:13/09:22, and POST_EOD is 18:35/19:05/19:35. The historical 2026-08-27 POST_EOD result was `FAILED / NOT SALVAGED`; no manual rerun or backfill is authorized. The runtime contract is `PRESERVE_FROZEN_SCIENCE_DECOUPLE_RUNTIME`; watchdog trigger proof (`PRODUCTION_PROVEN`) is separate from capture proof.
- **Cloudflare:** current `origin/main` source/bundle/config/profile/package identity is freshly attested; preparation returns `CLOUDFLARE_PRODUCTION_PREPARED_NONAUTOMATIC`, while the active candidate is intentionally not promoted. Windows V1 remains the sole active automatic controller and all stale Cloudflare one-shot tasks are disabled.
- **Stockbit Stream:** isolated smoke produced 5/5 `OK`, 150 normalized posts, and `DATA_READY` under a throwaway R2 prefix; genuine scheduled top-200 proof remains pending.
- **Safety boundary:** do not infer dates or negative authority, access protected outcomes, refit or score V4-X1, mutate counters, rewrite canonical data, backfill, deploy, or add an unreviewed adapter.

## Branch and history discipline

- Prefer one material branch per current lane and use commits within that lane for minor cycles.
- Create an independent audit branch only when independence is meaningful for a scientific or destructive gate.
- Close stale PRs when their conclusion is final; use archive tags and tombstones for historical recovery.
- A branch deletion is not runtime retirement; verify workflows and scheduled tasks separately.
- Keep the live remote branch set well below 100 and run hygiene before it becomes architectural documentation.

## Current project decision

The project is in system-completion mode, not model-search mode.

```text
canonical data capture
    ↓
EOD clean scoring
    ↓
Decision V2
    ↓
Sizing V1
    ↓
Execution V1
    ↓
Official IDX OpenPrice admission
    ↓
CA/accounting safety
    ↓
restart/idempotency-tested cloud paper orchestrator
    ↓
prospective paper portfolio
    ↓
whole-stack evaluation
```

Sizing remains **10% per seat/name, maximum 10 seats**. If fewer names qualify, keep residual cash; do not renormalize the remaining names upward.

Do not reopen Decision research, Path Risk rescue work, probability/payoff rescue work, rejected historical source work, or new alpha experiments merely because E2E integration exposes operational inconvenience.

## Next authorized coordination actions

- **E2E cloud-first:** wait for the next genuine scheduled POST_EOD and verify the resulting cloud evidence. Do not manually rerun or backfill 2026-08-27.
- **Stockbit Intraday:** observe the first eligible cloud post-EOD cycle. Keep the Windows fallback available and restore it only through the documented reversible path if cloud proof fails.
- **Capture hygiene:** recover superseded capture code from `archive/capture-hygiene-v3/*` when needed.
- **Forward evaluation:** keep PR #89 separate; do not materialize protected targets or mutate counters, runtime, schedulers, or outcomes.

Historical PIT, ownership/free-float, market-breadth, old CA, O2, Stage3/4/5, Decision intermediate, and rejected source experiments remain archived or tombstoned. Recover them only through `archive/hygiene-v2/*` evidence when forensic reconstruction is required.
