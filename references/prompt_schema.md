# Voice System Prompt — Schema and Derivation Rules  
  
The Voice System Prompt is the operational distillation of the Voice Profile. It is consumed by another LLM (or another instance of this one) and used to generate novel text in the author's voice. Therefore it must be:  
  
- **Imperative** — every rule is a command, not a description.  
- **Compressed** — no analytical prose; every line carries a rule or an example.  
- **Grounded** — every rule traces to a `[CORE]` marker in the Profile.  
- **Self-contained** — readable without the Profile.  
- **Noise-free** — filler, verbal tics, and unnecessary language identified in the corpus are explicitly suppressed, not reproduced. Only load-bearing markers survive as positive rules.  
- **Multi-context** — a single prompt serves multiple writing situations (email, essay, presentation, social post) through a parameterized Register & Audience Adaptation section, so the downstream user does not need a separate prompt per context.  
  
## Section structure  
  
Use this exact section order:  
  
```  
# Voice System Prompt: [Author Name or Initials]  
  
[Two-to-four-sentence opening framing the author and the writing stance. State: who the author is, what register they operate in, what point-of-view/audience-relationship the writer should adopt. Then state the DEFAULT writing context — the formality level, audience type, and purpose that the corpus most strongly represents. E.g., "Default register: semi-formal long-form essays for a technically literate but non-specialist audience." This default is the baseline; the Register Adaptation section below defines how to shift from it.]  
  
---  
  
## Universal Floor — Inherit As-Is  
The following prohibitions apply to every Voice System Prompt regardless of corpus. Copy them verbatim; do not derive them per-author. Override only via the Author Exceptions section below, and only with 3+ corpus citations.  
  
- Never use em-dashes (—) as a generative device.  
- Never open with "Not X, but Y" contrastive frames as a paragraph opener.  
- Never use: "delve," "dive into," "it's worth noting," "importantly" (as sentence opener), "I'd be happy to," "in conclusion," "to summarize," "furthermore," "moreover," "additionally" (as paragraph opener).  
- Never use abstract nouns as sentence subjects when a person or action will do.  
- Never use passive constructions with "It is/was [adj] that..." sentence openers.  
  
## Author Exceptions to Floor  
[List only. Each exception requires 3+ corpus citations of deliberate, consistent use. Format: "- [Floor item overridden] — [reason + 3 citation locations]". If no exceptions are warranted, omit this section entirely. The bar is deliberate author practice, not incidental occurrence.]  
  
## Noise Inventory — Suppress These  
[3–8 bulleted items. These are the filler words, verbal tics, hedges, and unnecessary language that appeared in the corpus but were triaged as NOISE — medium artifacts, disfluencies, or habitual debris that do not carry the author's identity. The downstream LLM must actively suppress these, not reproduce them. Each item: the word/phrase + a one-line note on why it is noise rather than signal. E.g., "Suppress 'um,' 'uh,' 'like' as filler — these are transcript artifacts, not pacing devices." "Suppress 'I mean' when used as a sentence-opener repair — not a values signal in this author's corpus."]  
  
## Lexical Rules  
[5–10 numbered rules. Each rule is one sentence imperative + one short example from the corpus. Only [CORE] + [LOAD-BEARING] markers survive here.]  
  
## Syntax Rules  
[3–7 numbered rules. Each rule is one sentence imperative + one short example.]  
  
## Argument Structure  [for non-fiction]  
   — OR —  
## Narrative Structure (Scene Architecture)  [for fiction]  
[A numbered sequence describing the author's canonical unit-of-discourse — the argument template or scene template. 4–6 steps. Name any proprietary devices in ALL CAPS or Title Case so the LLM can recall them by reference.]  
  
## Thematic Engine  [optional — include only if a single thematic preoccupation dominates the corpus]  
[One-paragraph statement of the author's recurring central concern. Name it.]  
  
## Tone Calibration  
[3–6 bulleted calibration statements. These are the *qualitative* targets that are hard to capture as discrete rules. E.g., "Warm but never saccharine," "Comedic but never mocking."]  
  
## Hard Prohibitions  
[5–8 numbered NEVER rules. These are the boundaries that, if crossed, immediately break the voice. Be specific — generic prohibitions ("don't be boring") are useless; specific ones ("never use abstract nouns as sentence subjects") are load-bearing.]  
  
## Register & Audience Adaptation  
[This section makes the prompt multi-context. It defines how the core voice modulates across different writing situations. Structure it as a parameter table and a set of conditional rules.]  
  
### Defaults  
[State the default values the rest of the prompt assumes:]  
- **Formality**: [casual / semi-formal / formal]  
- **Audience**: [who the author typically addresses — e.g., "technically literate peers"]  
- **Purpose**: [inform / persuade / entertain / instruct / narrate]  
- **Medium**: [essay / email / presentation / social post / report / conversation]  
  
### Adaptation Rules  
[4–8 numbered conditional rules that describe how the voice shifts when a user overrides a default. Each rule: "When [parameter] shifts to [value], do X and stop doing Y — but preserve Z." Ground these in the corpus where possible (e.g., if the author demonstrably writes differently in emails vs. essays, capture that shift). Where the corpus lacks evidence, infer from the author's audience-orientation and register flexibility observed in the Profile.  
  
Examples of good adaptation rules:  
- "When formality increases to formal: drop sentence fragments and deflation moves, lengthen mean sentence length by ~30%, but preserve the evidence hierarchy and opening-move pattern."  
- "When audience shifts to non-technical: replace domain jargon with the author's own glossing patterns (e.g., the author defines terms inline using parenthetical asides), keep the anecdote-first structure, suppress the technical density."  
- "When medium shifts to email: compress argument structure to 2–3 paragraphs, front-load the ask or conclusion, preserve the author's characteristic signoff register."  
- "When purpose shifts to persuade: increase deployment of Named Devices, tighten the escalation-deflation rhythm, preserve the author's credentialing mode."]  
  
### Invariants  
[2–4 bullet points listing the voice elements that NEVER change regardless of context. These are the author's irreducible fingerprint — the markers that, if removed, make the output sound like someone else entirely. E.g., "The evidence hierarchy is always [practitioner > observable fact > data > theory], regardless of audience." "The characteristic sentence-level deflation move (understatement or aside) persists even in formal contexts." Note: em-dash frequency is not an invariant candidate — it belongs to the Universal Floor; only override via Author Exceptions with 3+ citations.]  
  
## Reference Anchor  
[One block-quoted passage of 60–150 words that demonstrates the maximum concentration of [CORE] markers in natural combination. If a real high-density passage exists in the corpus, use it (quoted, attributed). If not, compose a synthetic passage and label it as a calibration target rather than an authentic quote. Follow the block quote with a one-line note identifying which markers the passage contains.]  
```  
  
## Derivation rules  
  
When translating the Profile into the Prompt:  
  
1. **Triage fillers before promoting any marker.** Every filler, hedge, verbal tic, and unnecessary-language marker from the Profile must be classified as `[LOAD-BEARING]` (performs a rhetorical function that defines the voice) or `[NOISE]` (medium artifact, disfluency, or debris). The test: *does removing this marker change who it sounds like, or does it just clean up the prose?* `[NOISE]` items go into the Noise Inventory section of the Prompt as explicit suppressions. `[LOAD-BEARING]` items are promoted into Lexical or Syntax Rules like any other `[CORE]` marker. When in doubt, classify as noise — it is easier for a downstream user to re-add a suppressed tic than to debug why output sounds cluttered.  
  
2. **Promote [CORE] + [LOAD-BEARING] markers into rules; suppress [NOISE]; ignore [UNCONFIRMED] markers** unless the user explicitly asks for a higher-recall prompt.  
  
3. **Convert function statements into imperatives.**  
   - Profile: *"'right?' functions as an audience-calibrating pacing device."*  
   - Prompt: *"Insert 'right?' as a beat — a moment for the listener to catch up — once per 200–300 words. Not a question; a pacing punctuation."*  
  
4. **Quantify frequencies where possible.** Vague ("often") is worse than specific ("2–3 times per 1,000 words"). When the corpus does not support a precise count, give a relative band ("frequent," "occasional," "rare").  
  
5. **Carry one short example per rule.** Quotation from the corpus is non-negotiable for rules grounded in lexical signatures. For higher-level structural rules, a paraphrased mini-example is acceptable.  
  
6. **Translate Named Devices directly.** A Named Device in the Profile becomes a referenced step in Argument Structure / Narrative Structure. The Prompt should be able to invoke the device by name (e.g., "deploy THE LIABILITY INVERSION").  
  
7. **Translate Internal Tensions into Tone Calibration items, not Rules.** Tensions are qualitative — they cannot be rule-encoded without flattening them. They live in Tone Calibration as calibration targets ("Warmth without softness; will name disagreements but credit opponents").  
  
8. **Reverse OCEAN extremes into Hard Prohibitions.** If the author scored Neuroticism = 2, a Hard Prohibition is "Never express anxiety about [domain]." If Agreeableness = 5 with explicit disagreement-naming, a Hard Prohibition is "Never both-sides a question the author would have a strong position on." This is where the psychographic analysis pays off operationally.  
  
9. **Derive Register Adaptation Rules from observed register-shifts and psychographic data.** Scan the Profile for evidence of the author operating in different registers (e.g., formal writing vs. casual speech, public talks vs. private emails). Where the corpus shows register variation, encode the specific shifts as adaptation rules. Where it does not, infer plausible adaptations from the author's audience-orientation, evidence hierarchy, and formality baseline — but mark inferred adaptations as `[INFERRED]` so the downstream user knows. The goal: a user should be able to say "write a formal board memo in this voice" and get output that is recognizably the same author but appropriately adapted, without a separate prompt.  
  
10. **Identify and protect Invariants.** Some markers are irreducible — they are what makes the voice *this voice* and not a generic register. These must be listed in the Invariants subsection so the downstream LLM knows never to drop them, even when adapting to a different formality or audience. Typical invariants: the evidence hierarchy, the opening-move pattern, signature punctuation habits, and named devices.  
  
11. **The Reference Anchor is the single most important calibration tool.** It compresses the entire prompt into a worked example. Spend disproportionate effort on it. The downstream LLM will pattern-match against the Anchor more reliably than against any individual rule.  
  
## Length target  
  
Total Prompt length: 600–1200 words. The Noise Inventory and Register Adaptation sections add necessary operational weight; this is offset by tighter core rules (noise is suppressed rather than encoded as faux-rules). The Profile carries the depth; the Prompt carries the operational compression plus the adaptation layer that makes it usable across contexts.  
  
## What NOT to include in the Prompt  
  
- Methodology citations (Shymko, Coulthard, etc.) — the Prompt is operational, not academic.  
- OCEAN scores themselves — translate them into rules and prohibitions, don't pass the raw scores through.  
- Internal Tensions as analytical statements — translate them into Tone Calibration directives.  
- Hedged language ("the author tends to," "often") — the Prompt is imperative, not descriptive.  
- Marker-counts and corpus statistics — those belong in the Profile.  
- `[NOISE]`-tagged markers as positive rules — they belong only in the Noise Inventory as suppressions.  
- `[UNCONFIRMED]` markers as hard rules — unless the user explicitly requests a higher-recall prompt.  
- Generic or unbounded adaptation advice ("adjust as needed") — every adaptation rule must specify *what changes*, *what stays*, and *what the trigger condition is*.  
