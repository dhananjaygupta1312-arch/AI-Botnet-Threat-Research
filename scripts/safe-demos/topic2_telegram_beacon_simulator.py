"""
SYNTHETIC DEMO ONLY.
Generates local log entries resembling CARBONATO-pattern beaconing
behavior (outbound polling to a Telegram-style endpoint + periodic
Docker port-2375 scan activity), for testing the Sigma rules in
02-ai-command-hierarchy-botnet/detection/sigma-rules.yml.

Makes NO real network connections. Writes only to a local file.
"""
import json
import random
from datetime import datetime, timezone

OUTPUT_FILE = "topic2_synthetic_log.jsonl"


def simulate_telegram_beacon(count=20):
    events = []
    for _ in range(count):
        events.append({
            "timestamp": datetime.now(timezone.utc).isoformat(),
            "event_type": "network_connection_simulated",
            "destination_hostname": "api.telegram.org",  # synthetic only
            "process_name": random.choice(["python3", "node"]),
            "container_context": "docker",
            "bytes_sent": random.randint(150, 900),
            "note": "SYNTHETIC EVENT - Sigma rule test fixture, no real connection made"
        })
    return events


def simulate_docker_scan(count=12):
    events = []
    base_ip = "10.0.0."
    for _ in range(count):
        events.append({
            "timestamp": datetime.now(timezone.utc).isoformat(),
            "event_type": "network_connection_simulated",
            "source_ip": f"{base_ip}{random.randint(2, 254)}",
            "destination_port": 2375,
            "note": "SYNTHETIC EVENT - propagation scan test fixture"
        })
    return events


if __name__ == "__main__":
    all_events = simulate_telegram_beacon() + simulate_docker_scan()
    with open(OUTPUT_FILE, "w") as f:
        for e in all_events:
            f.write(json.dumps(e) + "\n")
    print(f"Wrote {len(all_events)} synthetic events to {OUTPUT_FILE}")
