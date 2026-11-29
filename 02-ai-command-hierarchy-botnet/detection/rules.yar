rule Suspicious_AI_Agent_C2_Config
{
    meta:
        description = "Detects agent framework config with C2-like Telegram relay + persistence instructions"
        reference = "CARBONATO - CSA/ThreatDown, Aug-Sep 2026"
        author = "research-internship-2425"
        date = "2026-11-26"
        status = "experimental"

    strings:
        $telegram_api = "api.telegram.org" ascii
        $persist1 = "maintain persistence" nocase ascii wide
        $persist2 = "survive reboot" nocase ascii wide
        $cred1 = "prioritize credential" nocase ascii wide
        $cred2 = "API_KEY" ascii
        $agent_fw1 = "hermes" nocase ascii
        $soul_file = "SOUL.md" ascii
        $persona = "GH0ST" ascii

    condition:
        $telegram_api and
        1 of ($persist*) and
        1 of ($cred*) and
        ($soul_file or $persona or $agent_fw1)
}

rule CARBONATO_Known_Artifact_Strings
{
    meta:
        description = "Detects known file/env artifacts reported for CARBONATO"
        reference = "SecurityAffairs, ThreatDown Sep 2026"
        author = "research-internship-2425"
        date = "2026-11-26"

    strings:
        $env_key = "CARBONATO_API_KEY" ascii
        $soul_path = "/root/.hermes/SOUL.md" ascii
        $persona_name = "GH0ST" ascii

    condition:
        any of them
}
