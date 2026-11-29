# Kill Chain — Autonomous Bot-Recovery Network (Hypothetical Synthesis)

## State Diagram (recovery logic is state-based, not linear)

```mermaid
stateDiagram-v2
    [*] --> Active
    Active --> HostWatchdogCheck: Periodic self-check
    HostWatchdogCheck --> Active: Implant healthy
    HostWatchdogCheck --> HostRecovery: Implant killed/missing
    HostRecovery --> Active: Re-pulled from registry (CARBONATO-pattern)

    Active --> C2Lost: Primary C2 unreachable
    C2Lost --> DGAFallback: Compute candidate domains
    DGAFallback --> Active: Domain resolves, C2 regained
    DGAFallback --> PeerFallback: All DGA domains fail
    PeerFallback --> Active: Known peer responds, relays new C2
    PeerFallback --> ZombieMode: No peers reachable
    ZombieMode --> Active: Hardcoded last-resort C2 responds
    ZombieMode --> ZombieMode: Continue degraded operation (local propagation only)
```

## MITRE ATT&CK Mapping
| Stage | Technique | ID |
|---|---|---|
| Host-level persistence | Scheduled Task / Watchdog respawn | T1053 |
| Network C2 resilience | Fallback Channels | T1008 |
| C2 resilience | Domain Generation Algorithms | T1568.002 |
| Peer coordination | Multi-hop Proxy / P2P relay | T1090.003 |
| Degraded survival | Fallback propagation without C2 | T1210 (adapted) |

## Stage Notes
Present this as a state machine, not a linear kill chain — "recovery" is
inherently about returning to a prior state after disruption. Contrast
this explicitly with Topic 2's linear kill chain in the report; the
contrast itself demonstrates technical depth.

**Research gap worth stating:** no public threat intel yet documents all
three resilience layers (watchdog + DGA + P2P) combined in one campaign.
That's a legitimate, citable observation — either single-layer resilience
still suffices for current attackers, or combined designs exist but
haven't been publicly attributed.
