rule Possible_Bot_Recovery_Watchdog_Pattern
{
    meta:
        description = "Detects watchdog-style container/process re-deployment config referencing an external registry, consistent with autonomous bot-recovery logic (CARBONATO-pattern)"
        reference = "Hypothetical synthesis - see analysis.md"
        author = "research-internship-2425"
        date = "2026-11-26"
        status = "experimental - behavioral pattern, not a known family"

    strings:
        $watchdog1 = "watchdog" nocase ascii wide
        $registry1 = "docker pull" ascii
        $registry2 = "registry.io" ascii
        $respawn1 = "restart_policy" ascii
        $respawn2 = "always" ascii nocase

    condition:
        1 of ($watchdog*) and
        1 of ($registry*) and
        1 of ($respawn*)
}

rule Possible_DGA_Domain_List
{
    meta:
        description = "Detects embedded lists of high-entropy, algorithmically-patterned domain strings consistent with a DGA fallback list"
        reference = "Conficker/Mirai-class DGA precedent"
        author = "research-internship-2425"
        date = "2026-11-26"

    strings:
        // Heuristic: multiple short, consonant-heavy pseudo-random domains
        // in sequence. In real analysis this is better done with entropy
        // scoring in a script (see scripts/safe-demos/) than pure YARA.
        $domain_pattern = /[a-z]{8,12}\.(com|net|org|info)/ ascii

    condition:
        #domain_pattern > 15
}
