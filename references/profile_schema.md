# Voice Profile — Schema and Conventions  
  
Use this exact section structure when writing the Voice Profile. The expert audience expects this order.  
  
## Header block  
  
```  
Voice Profile Document  
[Author Name or Initials]  
[Role / known biographical anchor — optional, only if confirmed in corpus]  
Corpus: [brief description, e.g., "Four podcast interview transcripts" or "Six chapters of fiction"]  
Sources: [titles or identifiers]  
Est. word count: [target-author turns only]  
Format coverage: [single-format / multi-format; note if register shifts]  
Cross-corpus: [Strong (≥3 sources) / Partial / Single-source — note tagging convention]  
```  
  
If the corpus is thin, add a one-line confidence note immediately under the header.  
  
## §1. Idiolect Markers  
  
Three subsections, in order:  
  
### 1a. Vocabulary  
  
For each marker:  
- One-line label (boldable).  
- Function — what this marker *does* rhetorically/psychologically. One sentence.  
- Quote — one short exact quotation from the corpus. ≤15 words.  
- (Optional) Replication rule — one imperative sentence telling a downstream writer how to deploy this marker.  
- `[CORE]` or `[UNCONFIRMED]` tag at the top of each marker.  
  
Cover at minimum: preferred intensifiers, hedges/fillers, profanity register, in-group/canonical terms, semantic fields the author returns to, forbidden vocabulary (terms explicitly rejected or systematically avoided).  
  
### 1b. Syntax  
  
Same marker format. Cover: sentence-length distribution and variance, sentence-opener inventory, self-correction/repair patterns, clausal embedding habits, fragment/run-on tolerance, tag questions and pacing punctuation ("right?", "you know?", "see?"), conjunctive habits ("So," "But," "And then").  
  
### 1c. Lexical Signatures  
  
A two-column or three-column table of recurring phrases that appear at notably above-base-rate frequency.  
  
```  
Signature                        Function                              Example  
"phrase here"                    one-line function                     "exact quote from corpus"  
```  
  
These are the high-recall fingerprints — phrases that, encountered out of context, identify the author. Include 5–12 entries when the corpus supports them.  
  
## §2. Rhetorical Devices and Argument/Narrative Structure  
  
For non-fiction/discursive corpora, frame as "argument structure." For fiction, frame as "narrative structure." Cover, each as a tagged marker:  
  
- **Opening move** — how the author begins a unit (essay, scene, answer, paragraph).  
- **Structural preference** — deductive vs. inductive, top-down vs. bottom-up, claim-first vs. anecdote-first, the canonical scene/argument template.  
- **Deflation move** — how the author releases tension or undercuts register (humor, profanity, understatement, parenthetical aside).  
- **Escalation move** — how the author builds intensity (lists of three, repetition, escalating stakes).  
- **Closing move** — how the author resolves or refuses to resolve a unit.  
- **Evidence hierarchy** — ordered list (most to least trusted) of what counts as proof for this author. This is one of the most diagnostic sections. Number the list.  
  
### Named Devices  
  
A subsection listing proprietary recurring moves with Title-Case names (e.g., *The Liability Inversion*, *The Switcheroo*, *The Three-Legged Stool*). Each entry:  
- Name in bold + `[CORE]` / `[UNCONFIRMED]` tag.  
- One-sentence definition.  
- One example from the corpus.  
- Deployment note — when the author reaches for this move.  
  
Named Devices are the "branded" intellectual maneuvers that, once labeled, make the author's voice reproducible at the argument level rather than just the sentence level.  
  
## §3. Psychographic Profile  
  
### Big Five (OCEAN)  
  
Score each trait 1–10 from textual evidence. Render as a table:  
  
```  
Trait              Score   Behavioral signal in text                          Supporting quote  
Openness           N       one-sentence behavioral signal                     "short exact quote"  
Conscientiousness  N       ...                                                ...  
Extraversion       N       ...                                                ...  
Agreeableness      N       ...                                                ...  
Neuroticism        N       ...                                                ...  
```  
  
Every score must be defensible from a quote. Do not score on vibes.  
  
### Supplemental Dimensions  
  
Table format. Cover:  
  
- **Epistemic style** — empiricist / rationalist / authoritarian / phenomenological / experiential. One-line rationale.  
- **Credentialing mode** — title-based / output-based / experience-based / lineage-based. How does the author establish authority?  
- **Audience orientation** — expository, performative, companionate, adversarial, Socratic, didactic. Whom is the author imagining?  
- **Contrarianism profile** — none / structural-mild / data-conditioned / oppositional / contrarian-by-default. How does the author handle disagreement?  
  
Add other dimensions if the corpus warrants (e.g., temporal orientation, locus of control, in-group/out-group structure).  
  
### Internal Tensions  
  
A numbered list of 2–4 *productive contradictions* in the author's worldview or behavior that the corpus reveals. Each tension:  
  
- State the apparent contradiction in one sentence.  
- Show how it appears in the corpus (brief evidence).  
- Note whether the author appears to resolve it, ignore it, or treat it as a feature.  
  
Tensions are the most informative section for a writer trying to imitate this voice, because they identify the *generative friction* that produces the author's most distinctive moments. Without tensions, an imitation will read as flat or formulaic.  
  
## §4. Voice in Practice  
  
The only narrative-prose section. Three to five paragraphs synthesizing the foregoing analysis into a portrait that a writer could internalize. Hit:  
  
- The dominant register and what it accomplishes.  
- The mechanical pacing/structural rhythm at the sentence and paragraph level.  
- The author's relationship to evidence, audience, and time horizon.  
- The two or three things a writer must do — and the two or three things they must *not* do — to write convincingly in this voice.  
  
Close with a one-line "to write as [author]: do X, do Y, do Z" instruction set. This line is the bridge to the Voice System Prompt.  
  
## Tagging conventions  
  
- `[CORE]` — marker observed clearly in ≥3 independent sources OR appearing with high frequency and structural importance in a coherent corpus. Survives cross-corpus pressure.  
- `[UNCONFIRMED]` — marker observed in 1–2 sources, in a single context, or where evidence is ambiguous. Do not promote these into hard rules in the derived Prompt.  
  
Tag every marker. Untagged claims are forbidden — they leak unfalsifiable inference into the Profile.  
