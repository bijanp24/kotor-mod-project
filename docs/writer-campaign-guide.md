# Writer-Friendly Campaign Design Guide (KOTOR Mod Project)

This guide is for a person who is strong in game design, encounter design, and narrative design, but not deep in programming.

If you have run a D20 campaign, written quest arcs, or built branching conversations in tabletop prep notes, you already have most of the skill set needed here.

Your goal in this repository is not to become a software engineer. Your goal is to express quest logic, tone, pacing, and player choice in a format the game can execute.

---

## What You Are Actually Building

Think of this mod like a packaged one-shot campaign:

- The **module** is the map/location where play happens.
- The **quest states** are your campaign beats.
- The **dialog tree** is your social encounter script.
- The **conditions** are your skill checks and prerequisites.
- The **actions** are your consequences and rewards.
- The **scripts** are the game master enforcing rules automatically.

If you keep that mental model, the file structure becomes much easier to work with.

---

## The One Big Idea: Separate Rules From Flavor

This project has a strict split between:

1. `zz_e_*` (engine layer): reusable logic, no specific lore/IP references
2. `zz_sw_*` (Star Wars content): setting-specific text and names
3. `zz_xx_*` (replacement content): non-Star-Wars setting text/names

For a writer, this is similar to:

- Writing one **system-neutral adventure framework**
- Then writing two **setting skins** for that same framework

That separation is a core design rule in this repo. When in doubt:

- Put lore text in content files (`zz_sw_*`, `zz_xx_*`)
- Keep mechanics and flow in engine files (`zz_e_*`)

---

## Repo Tour (In Campaign Terms)

Use this as your map:

- `src/dialogs/engine/`
  - Branch structure and logic of conversations
  - Think: conversation flowchart with rule hooks
- `src/dialogs/content/`
  - Actual lines spoken by NPC and player
  - Think: your written script pages
- `src/quests/engine/`
  - State machine and progression model
  - Think: quest phase outline
- `src/quests/content/`
  - Journal text shown to player
  - Think: quest log copy
- `src/scripts/engine/`
  - Reusable mechanical behavior
  - Think: your GM procedure notes
- `src/scripts/content/`
  - Scenario-specific event scripts
  - Think: scene-specific trigger instructions
- `docs/`
  - Process and architecture docs
  - Think: team playbook

---

## A Writer's Translation of "Programming Terms"

You only need a lightweight vocabulary:

- **ResRef**: Internal filename/ID (machine-facing)
- **Tag**: Runtime identifier used by scripts (lookup name)
- **Condition script**: "Can this line/choice appear?" check
- **Action script**: "What happens when this line is chosen?" effect
- **Global variable**: Persistent quest state value
- **OnEnter / OnDeath / OnUsed**: Event hooks (when X happens, run Y)

You do not need to memorize code syntax to use these effectively.

---

## How Dialog Is Split Here (Important)

In this repo, conversation design is deliberately split in two layers:

1. **Structure file**: [src/dialogs/engine/zz_e_dlg_guardian.json](/C:/Users/bijan/RiderProjects/kotor-mod-project/src/dialogs/engine/zz_e_dlg_guardian.json)
   - Node graph
   - Which reply leads to which entry
   - Which condition or action script is attached
   - Text keys like `guardian_greeting` and `pc_offer_trade`
2. **Text file**: [src/dialogs/content/zz_sw_dlg_guardian_text.json](/C:/Users/bijan/RiderProjects/kotor-mod-project/src/dialogs/content/zz_sw_dlg_guardian_text.json)
   - Actual prose lines for those keys

This is similar to:

- One document for the flowchart
- One document for the script pages

That split lets designers tune flow while writers tune tone.

---

## Quest States as Encounter Beats

The project uses quest state numbers (for example: `10`, `20`, `30`, `40`, `50`).

Treat them like clean campaign milestones:

- `10`: Player discovers situation
- `20`: Player meets key NPC/problem owner
- `30`: Player gains access/commitment
- `40`: Midpoint complication (ambush/reversal)
- `50`: Resolution complete

This is very close to encounter pacing in tabletop:

1. Hook
2. Contact
3. Commitment
4. Twist
5. Payoff

When you propose new quest flow, draft it in this beat format first. It keeps implementation predictable.

---

## Your First Useful Contribution (No Heavy Coding)

If you want to start contributing immediately as a writer/designer, do this sequence.

1. Pick one dialog branch to improve
2. Update the text keys in the content file
3. Verify the corresponding structure node still points to the right keys
4. Add or refine journal text for the same branch outcome
5. Add a short design note in docs if the branch changes intent/pacing

You can deliver high-value improvements before touching any NWScript.

---

## Practical Workflow: Editing Dialog Text Safely

Use this checklist every time:

1. Open the text file under `src/dialogs/content/`
2. Edit values only (the right side of each text key)
3. Do not rename a key unless you also update every reference in structure files
4. Keep bracketed mechanics labels if used (`[Persuade]`, `[Attack]`, `[Pay 500 credits]`)
5. Keep line intent aligned with attached condition/action

Example alignment rule:

- If a choice has condition `zz_e_cond_credits500`, your line should still communicate a payment action.
- If a line fires `zz_e_act_hostile`, the prose should read as escalation.

This prevents "ludonarrative mismatch" where text promises one outcome but scripts execute another.

---

## Practical Workflow: Designing New Branches

When you want to add a branch, think in this exact order:

1. **Intent**: What player fantasy does this serve?
   - Example: "Clever negotiator reduces price with social skill"
2. **Gate**: What qualifies the player?
   - Example: Persuade 5+
3. **Cost or risk**: What is spent or endangered?
   - Example: 300 credits instead of 500
4. **Consequence**: What changes in quest/world?
   - Example: Set quest to state 30, open merchant
5. **Text expression**: How do NPC and PC lines signal this clearly?

If your design has those five parts, implementation is usually straightforward.

---

## Read This Before You Touch Script References

You will often see script names attached to nodes:

- Conditions: `zz_e_cond_persuade5`, `zz_e_cond_credits500`
- Actions: `zz_e_act_trade`, `zz_e_act_quest30`, `zz_e_act_openstore`

As a writer, your safest move is:

1. Reuse existing scripts when possible
2. Propose new scripts only when no existing one fits

Why: new scripts require implementation/testing effort, while reusing existing hooks keeps design velocity high.

---

## D20 Framing for Conditions and Actions

You can treat dialog hooks like this:

- Condition script = `CanAttemptCheck()`
- Action script = `ApplyOutcome()`

In tabletop language:

- Condition is "Do you meet the prerequisite?"
- Action is "Resolve the branch result"

Examples in this repo:

- `zz_e_cond_persuade8`: high social gate
- `zz_e_cond_credits300`: resource gate
- `zz_e_act_trade`: spend currency + progress quest
- `zz_e_act_give_keycard`: grant key item

This is the same structure as:

1. Call for check
2. Verify result
3. Apply consequence

---

## Writing Quality Rules for Branching Dialog

For this style of RPG dialog, use these craft rules:

1. Keep player choices semantically distinct
2. Signal mechanics honestly in the choice text
3. Give each path a different emotional tone, not only different reward math
4. Keep NPC responses short enough to scan during repeated testing
5. Avoid lore-only exposition unless it unlocks a choice, clue, or motivation

You can think of each node as both:

- A narrative beat
- A UI button players evaluate quickly

So each line should carry both flavor and tactical information.

---

## Journal Writing Guidance

Journal entries in `src/quests/content/` are not just story recap. They are player orientation tools.

For each state entry, include:

1. What changed
2. What the player learned
3. What the likely next move is

Good journal text answers: "What am I doing, and why now?"

If you have tabletop experience, treat journal entries like between-session recap notes written for the player.

---

## Common Non-Programmer Mistakes (And How To Avoid Them)

1. Renaming keys casually
   - Risk: broken references
   - Fix: if key changes, update all files that reference it
2. Writing text that conflicts with mechanics
   - Risk: player confusion
   - Fix: check attached condition/action before final prose
3. Overloading one branch with all lore
   - Risk: pacing drag
   - Fix: distribute exposition across optional asks
4. Adding outcomes without state updates
   - Risk: quest dead-ends
   - Fix: confirm branch triggers appropriate quest action
5. Mixing setting-specific lore into engine-layer files
   - Risk: breaks IP/content separation design
   - Fix: keep lore in content layer files

---

## Collaboration Contract Between Writer and Implementer

When you hand off a branch change, include this short spec:

1. Narrative intent (1-2 sentences)
2. Player-facing choice text
3. Required condition (if any)
4. Expected action/outcome
5. Quest state before and after

Template:

```md
Intent:
- Player can bargain down the price through social skill.

Choice Text:
- [Persuade] 500 credits is steep for surplus gear that's been sitting here for years.

Condition:
- Persuade >= 5 (`zz_e_cond_persuade5`)

Outcome:
- NPC offers reduced price (300 credits).
- On acceptance, deduct credits and set quest state to 30.

State Transition:
- 20 -> 30
```

This format is clear for both narrative review and implementation work.

---

## Lightweight Validation Pass Before Commit

Before calling a change "done," run this writer-focused QA pass:

1. Does every new/edited choice have clear intent and consequence?
2. Do mechanics labels in text match the actual gating?
3. Do quest-state transitions still form a complete loop with no dead-end?
4. Is tone consistent for the chosen content layer (`zz_sw_*` vs `zz_xx_*`)?
5. Did you avoid accidental key renames?

This catches most integration issues early.

---

## Suggested Next Writing Tasks In This Repo

If you want a concrete starting backlog:

1. Tighten the guardian conversation for stronger contrast between diplomacy, coercion, and mercantile paths.
2. Add optional lore asks that reveal ship history without blocking progression.
3. Improve journal entry readability for each state (`10` to `50`) as clear action prompts.
4. Mirror any strong `zz_sw_*` line improvements into `zz_xx_*` equivalents so both content tracks stay aligned.

---

## Final Note

You are not "just writing text." In an RPG mod, you are defining player agency surfaces.

If you think in encounter design terms, keep the branch intent explicit, and respect the structure/text split used here, you can contribute at a high level without deep programming work.
