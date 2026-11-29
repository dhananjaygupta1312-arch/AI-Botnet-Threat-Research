## Indicators of Compromise — Autonomous Bot-Recovery Network (Hypothetical)

| Type | Indicator | Context | Confidence | Source |
|------|-----------|---------|------------|--------|
| Behavioral | Container killed + re-pulled from external registry within ~30s | Watchdog recovery mechanism | Hypothetical (real precedent: CARBONATO) | CSA Sep 2026 |
| Network | High volume of NXDOMAIN responses to short, high-entropy domains | DGA fallback attempt | Hypothetical (real precedent: Conficker/Mirai DGA) | Public DGA research |
| Network | Unexpected peer-to-peer traffic between hosts with no shared legitimate service | P2P fallback rejoin | Hypothetical | Wang/Sparks/Zou, UCF P2P botnet paper |
| Host artifact | `restart_policy: always` paired with pull commands to non-corporate registry | Persistence/recovery config | Hypothetical | Derived pattern |

### Naming conventions used
- Internal taxonomy: `ABRN-01` through `ABRN-03` for sub-mechanism variants if documenting hypothetical evolutions
- MITRE ATT&CK mapping: T1053 (Scheduled Task/Persistence), T1568.002 (DGA), T1090.003 (Multi-hop Proxy)
- Confidence levels here are deliberately marked "Hypothetical" throughout — do not present these as observed-in-the-wild IoCs in the report; frame them as detection hypotheses derived from real precedent.
