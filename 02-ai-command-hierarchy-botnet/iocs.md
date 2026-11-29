## Indicators of Compromise — AI Command-Hierarchy Botnet (CARBONATO)

| Type | Indicator | Context | Confidence | Source |
|------|-----------|---------|------------|--------|
| File path | `/root/.hermes/SOUL.md` | Persona file, overwritten by attacker | High | SecurityAffairs/CSA Sep 2026 |
| String artifact | `GH0ST` persona name inside SOUL.md | Renamed malicious persona | High | ThreatDown/Forkast Aug 2026 |
| Env variable | `CARBONATO_API_KEY` | Attacker's own gateway auth | High | SecurityAffairs Sep 2026 |
| Network | Outbound traffic to `api.telegram.org` from unexpected server workloads | C2 channel | Medium (legit Telegram bots exist) | Forkast/CSA |
| Network | Repeated scans on destination port 2375 across a subnet, ~5 min interval | Propagation | High | The Hacker News Sep 2026 |
| IP (C2) | 45.79.183.61 | Reported C2 address | High | CSA research note |
| IP (C2) | 91.99.195.164 | Reported C2 address | High | CSA research note |
| IP (C2) | 213.136.79.115 | Reported C2 address | High | CSA research note |
| IP (LLM gateway) | 213.136.83.197 | Operator-controlled LLM gateway | High | CSA research note |
| Framework | Hermes Agent (Nous Research, MIT license) | Abused-but-legitimate framework — do not blocklist outright | N/A | Forkast Aug 2026 |

### Naming conventions used
- Vendor name: CARBONATO (as publicly reported by ThreatDown)
- MITRE ATT&CK mapping: T1071.001, T1102.002, T1552.001, T1046, T1036
- Note: all IP/domain IoCs above are from public reporting — cite the
  source directly in the report rather than treating them as independently
  discovered.
