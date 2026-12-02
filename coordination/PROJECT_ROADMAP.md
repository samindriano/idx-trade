# IDX roadmap

[Team status](TEAM_STATUS.md) tracks the latest owners, blockers, and operational decisions. Use the controlling specifications and checkpoints for frozen acceptance criteria.

## Investment research

Study listed companies over longer horizons using financial statements as they were known at the time. Start from versioned filings and verified publication times, then establish coverage across issuers and periods before testing investment hypotheses. The existing [financial representation audit](https://github.com/samindriano/idx-trade/blob/f2f401e3e68893426858a60e1093832cf122bd41/docs/checkpoints/2026-08-16_FINANCIAL_REPRESENTATION_V2_STRUCTURAL_AUDIT.md) established usable support for leverage, cash, and margin features in part of the historical sample. Growth features had insufficient training coverage under that audit's rules.

## Systematic trading and paper baseline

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

## Retained research

- **Foreign flow.** Retain the representation and the [outcome-blind behavioral audit](https://github.com/samindriano/idx-trade/blob/0c8703a1965dce61ff1610a9dcfc71bbd162c807/docs/checkpoints/2026-09-04_FOREIGN_FLOW_BEHAVIORAL_FORENSICS_V1.md). Mechanical reproduction passed and full universe coverage remains unresolved.
- **Stockbit community behavior.** PARKED. The hypothesis is that unusually strong community reactions, measured relative to contemporaneous price and market conditions, may add information. Any future test needs timestamped prospective posts and a baseline that controls for information already in V4-X1. See the [original hypothesis](https://github.com/samindriano/idx-trade/blob/c554f0150d16c8c39fb1000b4a0a5f82f52f9d8d/docs/RESEARCH_IDEA_BACKLOG.md#parked--stockbit-behavioral-sentiment--retail-emotional-excess).
- **Price/trend and reliability.** Retain the existing sidecar work and its limits in the [lineage map](../docs/repository_hygiene/RETAINED_LINEAGE_V2.md#6-retained-parallel-researchdata-lanes).

## Research archive

Decision tuning is closed. Decision V2 is the incumbent, and the 600-session development set is consumed for that search. Before reopening a historical hypothesis, check the [experiment tombstones](../docs/repository_hygiene/EXPERIMENT_TOMBSTONES_V2.md) and [retained lineage](../docs/repository_hygiene/RETAINED_LINEAGE_V2.md). Prior roadmap detail, superseded diagrams, the unprioritized idea backlog, and historical handoffs are recoverable from the [pre-cleanup snapshot](https://github.com/samindriano/idx-trade/tree/c554f0150d16c8c39fb1000b4a0a5f82f52f9d8d).

Three results are worth keeping easy to find:

- The [clean V2 Open challengers](https://github.com/samindriano/idx-trade/blob/4802185999409fc3f5db7ae4d6474eef1a6de92d/docs/checkpoints/2026-08-13_CLEAN_V2_OPEN_ALPHA_HISTORICAL_INDEPENDENT_ACCEPTANCE.md) failed the frozen paired improvement gate. Clean V2 remained the historical parent.
- The [fixed financial-reporting event overlay](https://github.com/samindriano/idx-trade/blob/d007077694ad861abd86f21cc8f42f7575837298/docs/checkpoints/2026-09-19_ALPHA_CHALLENGER_FINANCIAL_EVENT_V1_RESULT.md) added no improvement on the tested swing score. Its result applies to that specification and horizon.
- The [effort-versus-result family](https://github.com/samindriano/idx-trade/blob/d007077694ad861abd86f21cc8f42f7575837298/docs/checkpoints/2026-09-19_ALPHA_CHALLENGER_EFFORT_RESULT_V1_STAGE_A_RESULT.md) reached structural validation. Redundancy in the volume transforms and unresolved input provenance blocked a historical model test.

Use one branch per active lane where practical. Record closed results in checkpoints or tombstones and link the exact historical revision when recovery matters.
