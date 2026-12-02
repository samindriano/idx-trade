# IDX Trade roadmap

[Team status](TEAM_STATUS.md) tracks the latest owners, blockers, and operational decisions. Use the controlling specifications and checkpoints for frozen acceptance criteria.

## Paper baseline

V4-X1 Clean alpha, Decision V2, Sizing V1, and Execution V1 are **DONE**. The paper system ranks eligible names after EOD, prepares orders with up to 10 seats at roughly 10% of NAV each, and simulates fills at the next session's official raw IDX Open. Residual cash is allowed. Target positions and simulated holdings remain independently observable because non-fills and pending orders can make them diverge.

The scheduled E2E paper runtime is **PARKED** during the ZAPI pause. Any future resumption starts with credential and input checks and a genuine eligible session. Missed sessions stay missing.

### Paper acceptance

- Demonstrate one fresh session from official market input through ranking, Decision V2, sizing, next-session fills, costs, corporate-action accounting, and durable holdings/cash/NAV. The run must complete without manual state edits.
- Verify deterministic restart after scoring, decision commit, order preparation, corporate-action capture, sells before buys, and fills before the closing state commit. Also verify restarts after dividend entitlement and payment. Pending orders must survive. State transitions, trades, and dividends must apply once.
- Retain sell-before-buy, liquidity and capacity limits, and explicit pending/non-fill handling. Cash-dividend receivables contribute to NAV and become spendable on payment. Unresolved structural corporate actions block the affected transition.

## Evaluation and deployment

1. **BLOCKED** · The [100-session alpha evaluation](../docs/checkpoints/2026-08-24_V4_X1_PROSPECTIVE_EVALUATION_PROTOCOL_V1.md) requires an admitted inventory and sealed target attestation. Protected outcome access remains gated.
2. **WAITING** · Whole-stack paper evaluation follows operational acceptance. It covers NAV, drawdown, turnover, transaction costs, fills, capacity, cash, holding duration, concentration, divergence between targets and holdings, corporate-action exceptions, and restart incidents. Freeze promotion criteria before using the results.
3. **PARKED** · Semi-live and live execution require a separate decision after whole-stack evaluation.

## Research archive

Decision tuning is closed. Decision V2 is the incumbent, and the 600-session development set is consumed for that search. Before reopening a historical hypothesis, check the [experiment tombstones](../docs/repository_hygiene/EXPERIMENT_TOMBSTONES_V2.md) and [retained lineage](../docs/repository_hygiene/RETAINED_LINEAGE_V2.md). Prior roadmap detail, superseded diagrams, the unprioritized idea backlog, and historical handoffs are recoverable from the [pre-cleanup snapshot](https://github.com/samindriano/idx-trade/tree/c554f0150d16c8c39fb1000b4a0a5f82f52f9d8d).

Use one branch per active lane where practical. Record closed results in checkpoints or tombstones and link the exact historical revision when recovery matters.
