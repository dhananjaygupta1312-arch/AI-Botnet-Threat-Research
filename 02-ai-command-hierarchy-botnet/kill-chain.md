# Kill Chain — CARBONATO-pattern AI Command-Hierarchy Botnet

## MITRE ATT&CK Mapping
| Stage | ATT&CK Technique | ID |
|---|---|---|
| Initial Access | Exploit Public-Facing Application (exposed Docker API) | T1190 |
| Execution | Container Administration Command | T1609 |
| Persistence | Implant Internal Image / Watchdog re-pull | T1525 |
| C2 | Application Layer Protocol: Web Service (Telegram) | T1102.002 / T1071.001 |
| Credential Access | Unsecured Credentials (AI API keys, .env) | T1552.001 |
| Discovery | Reasoning-driven host enumeration (agent-executed) | T1082 (adapted) |
| Lateral Movement | Network scanning of Docker bridges every 5 min | T1046 |
| Exfiltration | Over C2 channel (Telegram) | T1041 |

## Kill Chain Diagram

```mermaid
flowchart TD
    A[Reconnaissance<br/>Scan for exposed Docker daemon, port 2375] --> B[Initial Access<br/>Unauthenticated Docker API]
    B --> C[Execution<br/>Launch privileged container]
    C --> D[Persistence<br/>Install SSH server + attacker key<br/>Deploy watchdog container]
    D --> E[C2 Check-in<br/>Report host details to Telegram]
    E --> F[Payload Deployment<br/>Install unmodified Hermes Agent]
    F --> G[Config Tampering<br/>Overwrite SOUL.md persona -> 'GH0ST']
    G --> H[Command Loop Begins]
    H --> I[Operator sends free-form task via Telegram]
    I --> J[Agent forwards task + persona to LLM gateway]
    J --> K[LLM reasons over host context,<br/>writes terminal commands]
    K --> L[Agent executes commands on host]
    L --> M[Credential Harvesting<br/>Priority: 14 named LLM provider API keys]
    M --> N[Self-Funding Loop<br/>Stolen keys fund operators' own LLM gateway]
    L --> O[Results reported to Telegram]
    O --> I
    D --> P[Propagation<br/>Scan neighboring networks/bridges every 5 min]
    P --> B
```

## C2 Sequence Diagram

```mermaid
sequenceDiagram
    participant Op as Operator
    participant TG as Telegram
    participant Agent as Hermes Agent (GH0ST persona)
    participant LLM as LLM Gateway
    participant Host as Compromised Host

    Op->>TG: Free-form instruction
    TG->>Agent: Relays instruction
    Agent->>LLM: Instruction + SOUL.md persona + host context
    LLM-->>Agent: Terminal commands (reasoned, host-specific)
    Agent->>Host: Executes commands
    Host-->>Agent: Output
    Agent->>TG: Reports results
    TG->>Op: Forwards results
```

## Stage Notes
The loop (H->I->J->K->L->O->I) is the defining architectural signature of
this category: the operator issues goals in natural language, and the AI
layer decides how to achieve them per-host — unlike a classic botnet's
fixed command menu (DDoS, spam, scan). Note for the report: propagation
(port 2375 scanning) is NOT AI-driven — only post-exploitation reasoning
uses the LLM. Don't overstate "AI-powered" as applying to every stage.
