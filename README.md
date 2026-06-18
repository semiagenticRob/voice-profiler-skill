# voice-profiler-skill

A [Claude Code](https://claude.com/claude-code) skill that generates **forensic-grade
sociolinguistic voice profiles** and **multi-context voice system prompts** from an author's corpus.

Given sample text or transcripts, the skill produces two artifacts together:

1. **Voice Profile** — a long-form forensic-analytic document characterizing the author's idiolect,
   rhetorical architecture, and psychographic (Big Five / OCEAN) profile. Evidence-grounded, with a
   signal-vs-noise triage that separates load-bearing fillers from medium-artifact debris.
2. **Voice System Prompt** — an imperative, executable system prompt derived from the Profile. It
   suppresses identified noise (filler, verbal tics) and includes a **Register & Audience Adaptation**
   layer so a single prompt can flex across formality levels, audiences, and mediums (email, essay,
   talk, social post) while preserving the author's core voice.

The Profile is the source of truth; every rule in the Prompt traces back to a `[CORE]` marker in the
Profile.

## Layout

```
voice-profiler-skill.md      # the skill definition (name, methodology, operating sequence)
references/
  profile_schema.md          # section structure + tagging conventions for the Voice Profile
  prompt_schema.md           # section structure for the Voice System Prompt
  marker_inventory.md        # field-standard catalog of idiolect markers to search for
research/
  SOURCES.md                 # citation list for the grounding literature
```

## Methodology grounding

The skill is built on the sociolinguistic-profiling, forensic-linguistics, and computational-personality
literature (Shymko 2025; Coulthard & Johnson 2007; Park et al. 2014; Mairesse et al. 2007; the
Pennebaker/LIWC and stylometrics traditions). The source papers are copyrighted and are **not
redistributed** here — see [`research/SOURCES.md`](research/SOURCES.md) for the citation list.

## Ethics

The skill deliberately constrains its claims: OCEAN scores must be defensible from text alone, it
does **not** infer demographics (age, gender, ethnicity, nationality) from idiolect, it does not
fabricate markers, and it profiles one author per invocation. See the "What to avoid" section in the
skill for the full guardrails.
