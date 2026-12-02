# IDX

[![tests](https://github.com/samindriano/idx-trade/actions/workflows/tests.yml/badge.svg)](https://github.com/samindriano/idx-trade/actions/workflows/tests.yml)

IDX is an independent, point-in-time research project for equities listed on the Indonesia Stock Exchange. Its scope covers investment research and systematic trading. The current paper system ranks stocks daily and simulates trades in the Regular Market.

## Investment research

Longer-horizon research will start with company fundamentals and when investors could first have known them. The existing financial-data work provides an auditable starting point with partial historical coverage. See the [investment research roadmap](coordination/PROJECT_ROADMAP.md#investment-research) for the retained evidence.

## Project status

| Area | Status |
|---|---|
| Frozen paper baseline | **DONE**. V4-X1 Clean ranks eligible stocks over 5- and 10-session horizons. Decision V2 selects positions, and Sizing V1 allocates roughly 10% per position across at most 10 seats, with residual cash allowed. Execution V1 uses the next session's official IDX `OpenPrice` for simulated fills. |
| Local EOD processing | **ACTIVE** on available inputs according to the coordination ledger. |
| ZAPI-backed cloud capture and scheduled paper orchestration | **PARKED** at the owner's request. GitHub workflows for E2E paper, Official Open, Stockbit Stream, and Stockbit Intraday are disabled. Cloudflare production is in observe-only mode per the coordination ledger. |
| Prospective alpha evaluation | **BLOCKED**. The ledger records 2 of 100 sessions. The admitted inventory and sealed target attestation are still required. |
| Research integrity | **BLOCKED**. Population completeness and historical as-of authority remain unresolved. |

See [Team status](coordination/TEAM_STATUS.md) for owners, blockers, and current operational decisions.

## How the paper system works

1. **After the close**, EOD stock and index data feed the V4-X1 ranking. Decision V2 and Sizing V1 prepare paper orders for the next session.
2. **At the next session's open**, admitted official prices drive simulated fills and pending orders. The paper state tracks cash, holdings, and corporate-action receivables.
3. **During forward evaluation**, a separate protocol controls session admission and protected outcome access. Read the [frozen prospective protocol](docs/checkpoints/2026-08-24_V4_X1_PROSPECTIVE_EVALUATION_PROTOCOL_V1.md).

Runtime workflows select implementation revisions. See the [capture and runtime registry](docs/repository_hygiene/CAPTURE_RUNTIME_REGISTRY_V1.md) for the five capture families and their entry points. Provider credentials, raw captures, and paper state are external to the checkout.

## Develop locally

Use Python 3.11 or later. CI uses Python 3.12.

```bash
python -m pip install -e ".[dev]"
python -m pytest
```

For the Cloudflare scheduler tests, use Node.js 22 or later.

```bash
cd infra/cloudflare_github_scheduler
npm ci
npm test
```

| Location | Contents |
|---|---|
| [`src/idx_trade/`](src/idx_trade/) and [`tests/`](tests/) | Data contracts, capture adapters, evaluation gates, and tests |
| [`config/`](config/) and [`scripts/`](scripts/) | Versioned configuration and command-line entry points |
| [`infra/`](infra/) and [`.github/workflows/`](.github/workflows/) | Cloudflare scheduler and GitHub Actions |
| [Roadmap](coordination/PROJECT_ROADMAP.md) | Order of work and requirements for paper evaluation |
| [Experiment archive](docs/repository_hygiene/EXPERIMENT_TOMBSTONES_V2.md) | Closed research, negative results, and recovery references |
