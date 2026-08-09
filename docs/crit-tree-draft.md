# Crit tree draft + machinery requirements ledger (Code handoff)

> **Rev 4 note (2026-08-05, evening — THE TOKEN LAW; supersedes §3 and parts of §5/§6 below where they conflict):** marks and statuses are now ONE type — **token = glyph + pips (value) + ×N (duration)**, one per position (corner grammar per ui-spec §5.1). Lifecycle: created → **applies every round while alive** → dies by *expired* (×N hits 0; consumes 1/round), *overwritten*, or *consumed* — each death fires a **cause-tagged death trigger**. **Consumption-on-use is retired**: a mark is a duration-1 token; §3's "applied → consumed-or-retained" phases are superseded. **Overwrite = strict newest-wins, universal** (same-type included — a fresh ×1 replaces a ×3; overwrite doubles as dispel and fires the death event). **Persistence scope resolved**: duration IS the scope; tokens are round-counted across fight boundaries (Design ruling — owner veto open). **Retention re-specs as duration-tech** (chance to skip the tick, or +×N on proc) — no longer a consumption exception. New content this enables: token-state conditions ("while 2+ positions marked"), death-trigger effects (the **sacrifice** archetype — churn becomes an engine), and the **gardener keystone** ("your procs avoid occupied positions" — the chance-fills exception, sold never ambient). **P/S classification is now spatial** (owner ruling): *prefix applies to dice, suffix applies to slots* — Glint / mark power / +die-chance / Contagion / Max-tree = prefix-class; Hotspot / +slot-chance / slot-clock / terrain effects = suffix-class; non-spatial effects classify by adjacency, per node. Catalog seeds now: #1 crit (this doc), #2 dice-shape (Max), #3 **token-economy** (sacrifice/garden/dispel warfare). **This unblocks Code's 08-05 mark-corner flag in full** — one-token-per-position canonized, random-proc-overwrite answered (yes, universal), glyph alphabet = symbol + pips + ×N within the 3-channel ceiling. Engine notes: token type replaces separate mark state (rides the existing status ticker), death triggers join the trigger vocabulary with a cause condition, token death-rate is an income stat for the ecology sim (engine-loop watch: death-triggered payloads are priced knowing procs generate deaths passively).

> **Rev 3 note (2026-08-05, acquisition context changed):** mods are now acquired via the **vessel** (GDD §8.1/§8.3 revised): found mods run **live** all raid (field-tested), then extraction drafts **one prefix + one suffix** from randomly-married pairs. Nodes in this catalog classify by the operational test — *arithmetic-priceable → prefix* (Glint/Hotspot chances, mark power, +chance nodes), *policy-sensitive → suffix* (Contagion, Retention, clocks, Constellation, Bridge). Nothing below changes mechanically; the engine ledger is unaffected.

**Author:** Design Claude, 2026-07-15 (rev 2, same day — bonus-dice amendment). **Status:** first specialty catalog, drafted as a *machinery probe* (ADR-002 proto-first method applied to content). Numbers are placeholders by explicit owner decision — "balance later"; the **laws are architecture, not tuning**, and are canonical (GDD §8.5). Written for a cold Code-session read.

**Rev 2 headline — the die-primitive law:** *if it generates value, it's a die.* Mark bonuses are now **bonus dice** (e.g. a +1d4 mark), making marks citizens of the dice economy — every die-manipulator (the future Max/dice-shape tree, catalog #2) is a potential mark-buff. Synergy through a shared primitive: linear authoring, multiplicative build-space, exclusion graph polices the toxic intersections. Two pins guard it (§5).

---

## 1. The crit concept (owner's design)

Crit is **not** a damage multiplier roll at resolution. A **mark** lands on a die or a slot at round start (proc/clock), is **visible all planning phase**, and the player exploits it through arrangement — *the mark is rolled, the exploitation is planned.* Variance lives in where the mark lands; determinism in what you do about it. Preview-exact by construction (marks apply via the PROJECT_ROLL seam, which already wraps both preview and publish).

- A marked **die** carries its bonus wherever it goes — the mark **travels** through swaps/rotations.
- A marked **slot** is furniture — whatever value sits there gets the bonus.
- The **alignment game** (steer a marked die into a marked slot; both bonuses apply, additive) emerges from the commons — no keystone required.
- Render: bonus = ghost pips (a +3 mark shows three); die-marks and slot-marks need **distinct visual channels**.

## 2. The tree (tiers = catalog bands; charges in parentheses; all numbers first-pass epoch-2)

**Common**
- **Glint** — **25/50/75%** chance per round (by charge 1/2/3) to mark a random **die** *(retuned 2026-08-07 from 5/10/15 — epoch-2 proc-rate regime, owner; see max-tree-draft.md)*.
- **Hotspot** — **25/50/75%** chance per round to mark a random **slot** *(same retune)*. *(Anti-slot Hotspot = defensive crit — keep; nobody does defensive crit.)*
- **Seedling / Fallow** *(⚑ names; owner's family, 2026-08-07 — two mods per notation convention)* — **15/30/50% chance to mark an EMPTY die / slot.** Lower rate buys trample-immunity (never overwrites your own tokens; fizzles if no empty position — spread law). The garden archetype's native income: fills early, goes dormant on a full board, refills expiries — maintenance-crew procs. On-ramp to the gardener keystone (which converts the whole high-rate engine to empty-safe and stays strictly stronger); "chance-fills, intention-replaces" purchasable-only law working as intended. Pattern extendable to Max/Lucky as empty-variants (owner's option; bloat watch). **Double edge (owner, same day):** empty-only targeting means these can never overwrite a *curse* on an occupied position — trample-immunity cuts both ways (can't hurt the garden, can't clear the weeds). Churn cleanses by accident; garden keeps its afflictions — the archetype triangle's curse-vulnerability made mechanical, and one more customer for paid cleansing (§8.4).
- Marks grant **+1** base.

**Magic**
- **Mark power** — marks grant a **bonus die on a step ladder**: +1 flat → +1d2 → +1d4 by charge (sizes first-pass; the "+1 quantum" law was repealed here, magnitude is tier-gated instead). **The bonus die rolls at mark creation and its value is visible all planning phase** (see pin, §5) — a "+3 this round" mark, not a resolution-time roll. Charge upgrades are *visible as a bigger die* — magnitude scaling in the game's own vocabulary.
- **+Die chance** — +5/10/15% to die-mark chance.
- **+Slot chance** — +5/10/15% to slot-mark chance. *(Running both pools is the intended smart-player line: overlap rounds = alignment play.)*

**Rare**
- **Double-apply** — marks have 20/40/60% chance to apply twice (semantics pin pending: bonus counts double on its application).
- **Die clock** — one additional guaranteed die-mark every 5/4/3 rounds.
- **Slot clock** — one additional guaranteed slot-mark every 5/4/3 rounds. *(Clock laws apply: auto-stagger, auto-fire.)*
- **Contagion** — swapping a marked die also marks the swap partner. **Commit-only** (rotate_heal law — staging must not fire it; farming risk), staged spread shown as **ghost mark**. Note: this node revives the dead "pay a keeper" moment (0/48 in the epoch-1 logs) — first real reason to swap a good die.

**Keystone**
- **Constellation** (~charge 5) — every die and every slot rolls mark chance independently (up to 6 marks/round). Amplifier-class: worthless solo, ~6× on invested chance. Endgame convergence ≈ reliable +N everywhere ≈ the §5.3 "+all" shape — sanctioned as the short-lived summit build by owner ruling. *(Open: keep slot-marks single-roll as residual scarcity?)*
- **Retention** (~charge 5) — marks have 20/40/60% chance to not be consumed on use.
- **Bridge** (candidate, unnamed) — *your dice effects also apply to bonus dice.* The cross-catalog keystone: opens the Max-tree × crit marriage (Max your 1d4 mark = +4 guaranteed) as an explicit purchase. Exists because cross-scope reach is **sold, never ambient** (§5).

## 2b. The signed-pips law (owner, 2026-08-07)

**Mark values are signed** — "who says it always has to be positive." Sign × board-side = **four quadrants**, all on one alphabet: **+yours** (marks/buffs) · **−yours** (afflictions, the curse species) · **+theirs** (the boss self-ramp, §6.3) · **−theirs** (**suppression** — persistent −N marks on monster chips: anti-as-a-token; ignite's Searing was the first visitor, bundling damage with it). Clamp generalizes: **enemy stats never reduce below 1** (the Searing 1−1→1 precedent, now family-wide). Opens the defensive-crit wing for real: proc suppression onto enemy corners, contest the ramp with negatives instead of fire. Every future token family has a coordinate in this grid.

## 3. Mark lifecycle (machinery)

Marks are micro-entities with a three-phase lifecycle, and nodes hook different phases:
**created** (procs, clocks, contagion) → **applied** (at resolution; possibly twice) → **consumed or retained**.
Engine needs mark-phase hooks (created/applied/consumed) as dispatchable moments — the effect pipeline recursing one level down.

**Ecology:** Retention + clocks + contagion make mark population a birth-death process with a steady state (inflow: procs+clocks+player-pumped contagion; outflow: consumption × (1−retention)). In the new long-fight regime this gives fights an **internal arc** (sparse early → saturated late) with zero authored escalation. Equilibrium is closed-form checkable.

## 4. Requirements ledger — what this catalog demands from the engine

1. **Boost layer** (the big one): aggregated derived stats (`mark_power`, `die_mark_chance`, `slot_mark_chance`) that multiple effects contribute to, queried at proc/creation time. This is ADR-003's predicted "pull-aggregated Boosts" escape hatch — first content demanding it. Events for actions, **boosts for stats**.
2. **Mark state**: per-round transient state on dice and slots; value-carrying (`{target, value}`); rendered; cleared per persistence scope (ruling pending).
3. **Die as a first-class object** *(rev 2 — decision made, parallel-arrays option retired)*: dice now exist **outside the hand** (a mark's bonus die has a value, a range/max, a rolled-at moment, a **scope tag** — `hand` / `bonus` — and is manipulable by ops). One `Die` type serves hand dice, bonus dice, and whatever comes later; hand arrangement transports identity because the array entries *are* die objects. This supersedes the metadata-transport framing: content pressure (bonus dice) closed the open engine choice.
4. **Marks survive rerolls** (identity ≠ value; makes "reroll the marked die" a deliberate play).
5. **Projection awareness**: PROJECT_ROLL reads marks so +N lands identically in preview and publish (rides existing seam).
6. **Verb-reactions at commit only**, with **ghost-preview** of pending mark mutations (Contagion is the first customer).
7. **Per-entity proc rolls** (Constellation — trivial loop).
8. **Charge as runtime field** on Effects (`charge`, authored-start convention) + per-node `value_at(charge)` scaling hook.
9. **Mark-phase lifecycle hooks** (§3).
10. **All procs logged** (mark rolls, retention rolls, double-applies) or `validate_runlog.py` goes blind to +N deltas.
11. **Render channels**: die-mark vs slot-mark distinct; pip-count = value; ghost/pending state; **merged saturation treatment** at high mark counts (six simultaneous glows on a 3-column tray = nothing glows).

## 5. Laws pinned this sprint (canonical in GDD §8.5; listed here for the implementer)

- **Die primitive** — if it generates value, it's a die. Bonus dice are first-class `Die` objects, scope-tagged.
- **Creation-roll pin (non-negotiable)** — bonus dice roll **at mark creation** and display their value all planning phase. A resolution-time roll would be hidden-outcome crit: §7.6 violated, preview lies, the "mark is rolled, exploitation is planned" identity destroyed. Ghost-pips render the rolled value.
- **Scope law** — effects target `hand` scope by default; reaching `bonus` dice is **sold via bridge keystones, never ambient** (otherwise every dice-tree node silently buffs every crit build and "lowest die" stops meaning what the player thinks).
- Marks never stack on one target — they **spread** (redundant mark redirects to an unmarked target; fizzle if none).
- Stacking law: copies = frequency/coverage, never magnitude; author every node **at the stack** (sim 1/3/6 copies) and sim each charge curve.
- Clock auto-stagger; ripe clocks auto-fire (no ready-state warehousing).
- Closed verb set: no new inputs; "aiming" exists only as verb-reactions (Contagion).
- Commit-not-staging for all verb reactions.
- Exclusion graph enforced on the item; legendary/relational effects never enter tree catalogs.

## 6. Rulings pending (owner) — updated rev 4

1. ~~Mark persistence scope~~ **RESOLVED (rev 4):** duration is the scope; round-counted, fight-boundary-indifferent (owner veto open).
2. **Apply-twice semantics** — pin as "bonus counts double" (vs "applies to two targets" = a different node). Still pending.
3. **Constellation residual scarcity** — slot-marks stay single-roll? Still pending.
4. **Rooms↔rounds exchange rate** (GDD §8.6.1) — gates *all* numbers here. Still pending, still the biggest one.
5. **New (rev 4):** the adjacency rider — non-spatial effects (capacities, HP, meta) get their P/S label per node at authoring; expect a short list of judgment calls when catalog #2/#3 draft.

## 7. Sim modes required (Code lane; per rule 4 commit outputs to docs/sim-results/)

- **Combination-context evaluation** — amplifier-class nodes (Constellation, and the chance×power×double-apply economy) cannot be priced solo.
- **Steady-state ecology** — retention/inflow equilibria across fight lengths.
- **Phase-aware clock composition** — harmonics (LCM rounds) enumerable; sanctioned-nova frequency should be a chosen number.
- **Stack curves** — every node at 1/3/6 copies; charge curves per node.
- Everything stamped **epoch-2**; epoch-1 tables (short-fight gauntlet) are historical — don't mix (§5.3 precedent).
