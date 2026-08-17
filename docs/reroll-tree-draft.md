# Reroll tree draft (catalog #3 — fortune/rerolling; machinery probe, house format)

**Author:** Design Claude + owner, 2026-08-07. **Status:** first-pass; numbers placeholder, laws canonical. ⚑ Node names are proposals (naming gate). Origin: Lucky alone was too shallow for a tree (owner) — the tree is **rerolling itself**, with Lucky as its token.

**Notation convention (owner, 2026-08-07):** composite listings expand — "mark a die/slot" = two mods, "+N to base/mult/anti" = three mods. Every target combination is its own node (breadth-directive native).

**Tree identity — the futures tree.** The Max/Lucky temporal split (§8.6.12) becomes the catalog split: **Max is the certainty tree (states on the known); this is the fortune tree (odds on the unrolled).** Everything here touches rolls that haven't happened: procs, rerolls, keeps, advantage.

**The Lucky token** — die or slot, corner grammar, token law. A lucky **die** rolls twice-keep-better wherever it rolls (travels); a lucky **slot** grants advantage to whatever rolls in it (furniture). Composes with the swap gamble (a lucky `?` rolls with advantage — the gamble's odds bend, preview-exact via the weighted fold) and with bonus dice per the die-primitive law. **Lucky stacks in trials (owner ruling 2026-08-15; canonical semantics §3.2):** `Lucky ×N` = N+1 rolls, keep the highest — innate (BLUE's ×1), mod, and token Lucky sum their ×N; frequency stacking under §8.5's stacking law, ceiling-capped and self-balancing (diminishing per copy, never past the die's max). Pricing is die-dependent by intent: ceiling-chasing Lucky is GREEN-premium (only reach to 5–6), floor-fixing Lucky is near die-agnostic (the d4's fatter 1-chance means BLUE's innate does near-maximal rescue work) — sim in win%/tension, not raw EV.

## Nodes (owner's set)

**Common**
- **Lucky-die proc** *(⚑ name: Charm?)* — 25/50/75% per round to mark a random **die** Lucky (prefix).
- **Lucky-slot proc** *(⚑ name: Blessed Ground?)* — 25/50/75% per round to mark a random **slot** Lucky (suffix).

**Magic**
- **Cull** *(⚑ name)* — **reroll the lowest die at round start** (auto-op at planning entry, POST_ROLL; instance-recorded — this tree is the REROLLED-reaction economy's income engine; charge scales count? ⚑ 1/2/3 lowest by charge — owner confirm).
- **Keep** *(⚑ name: Hold Fast?)* — **keep the highest die at round end** (PRE_ROLL mask — the kept die survives the fresh hand into next round; canon note: a kept die produces no base-roll instance, so include-base reactions don't fire on it; charge ⚑ keep top 1/2/3). Interactions: a kept maxed die = a persistent engine while the Max token lives; keeping reduces hand churn (anti-stagnation watch, §7.4).
- **+1/+2/+3 base** · **+1/+2/+3 mult** · **+1/+2/+3 anti** *(three mods per the notation convention)* — flat additions to the projected pattern (PROJECT_PATTERN seam, preview-exact by construction; adjacency-rider classification per node).

**Keystone**
- **Fortune's Fortune** *(⚑ name; owner's design 2026-08-07)* — **your chance rolls are Lucky**: every proc roll (mark chance, Max chance, this tree's own procs) rolls twice, keeps better. Die-primitive logic at the summit — a proc chance is a hidden die, so the tree Lucky-ies it. Math: p → 1−(1−p)² (25→~44%, 50→75%, 75→~94%). Amplifier-class (worthless without proc investment — Constellation's combination-context pricing family).
- **Parting Gift** *(name owner-approved; owner's design 2026-08-15)* — **when a Lucky token dies unspent — `expired` or `overwritten`, never `consumed` — its host immediately rolls again and keeps the higher, in full view.** The token's last act is one more throw of fortune. Rulings (owner, all 2026-08-15): expiry procs fire at round start with the tick, *after* the fresh roll — **the final round is Lucky ×2, the crescendo** (the token burns brightest before it dies); **slot-hosted tokens reroll their seated die** (the host position defines the target); commit-time tramples are legal **because the gift is strictly upward** — the preview's number is a guaranteed floor, the proc can only exceed it (§3.4 holds; arrangements that will trample a Lucky token wear the `?`-range treatment); **the parting roll is a REROLLED event** (feeds this tree's reaction economy, instance-logged for the validator; places no tokens — no regress). Consumed is excluded on principle: a spent token already paid out — paying twice would double-dip. **Intent (owner):** token loss for optimal play should water the eyes — every trample is a small payday, so the churn build's collateral damage becomes its heartbeat. Death-economy note: first customer for the `expired` cause (sacrifice farms `overwritten`/`consumed`) — with this, all three death causes have a market. **Sim:** engineered trample (high-rate procs deliberately overwriting Lucky tokens) is a per-round ceiling-convergence engine — price it with the stack curves and the 25/50/75 proc mods.

**Scope ruling (owner, 2026-08-07):** *this tree touches dice-rolling and nothing else, ever* — no run-scale reach (frontier/voyage/ceremony rerolls are a different economy; the cross-scope door stays shut even at the keystone).

## Machinery notes
- Rides existing seams end-to-end: PRE_ROLL mask (Keep), POST_ROLL ops (Cull), REROLLED reactions (income for chip/proc effects — `cooldown_strike` is the reference impl), PROJECT_PATTERN (+N nodes), tokens (Lucky).
- Cull + Lucky compose: the lowest die rerolls with advantage if marked.
- Scope-segregation line extends here: Lucky competes for the same corners as marks and Max — three token types, two corner classes; portfolio placement is the skill.

## Sim requests (rule 4)
- Cull EV vs hand-size; Keep's churn reduction vs the fresh-hand anti-stagnation doctrine (does Keep make hands stale?).
- Lucky×Max×mark corner competition at 25/50/75 each — overwrite rates by build discipline.
- +N pattern nodes vs §5.3 additive discipline (flat adds are the safe shape, but sim the stacks: 1/3/6 copies each).
