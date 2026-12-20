# Warscore Rebalance

Each month, every country permanently records every development threshold it
has reached. Each owned province of an independent country then receives the
modifier for its owner's highest-ever threshold:

| Highest-ever development | Province warscore cost |
| --- | --- |
| 1000+ | -50% |
| 700+ | -40% |
| 500+ | -30% |
| 300+ | -20% |
| 250+ | -10% |
| 200+ | no modifier |
| 150+ | +25% |
| 100+ | +50% |
| 75+ | +75% |
| below 75 | +100% |

Subjects deliberately receive no modifier. The thresholds use a country's own
`total_development`; subject development is not included. Province modifiers
are refreshed on startup and monthly, so ownership and subject-status changes
are picked up on the next refresh.

`local_warscore_cost_modifier` is province-scoped, so the definitions live in
`common/event_modifiers`. The mod also sets
`NDefines.NDiplomacy.PEACE_COST_CONVERSION = 0.4`.
