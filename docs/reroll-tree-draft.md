# Reroll tree draft (catalog #3 — fortune/rerolling; machinery probe, house format)

**Author:** Design Claude + owner, 2026-08-07. **Status:** first-pass; numbers placeholder, laws canonical. ⚑ Node names are proposals (naming gate). Origin: Lucky alone was too shallow for a tree (owner) — the tree is **rerolling itself**, with Lucky as its token.

**Notation convention (owner, 2026-08-07):** composite listings expand — "mark a die/slot" = two mods, "+N to base/mult/anti" = three mods. Every target combination is its own node (breadth-directive native).

**Tree identity — the futures tree.** The Max/Lucky temporal split (§8.6.12) becomes the catalog split: **Max is the certainty tree (states on the known); this is the fortune tree (odds on the unrolled).** Everything here touches rolls that haven't happened: procs, rerolls, keeps, advantage.

**The Lucky token** — die or slot, corner grammar, token law. A lucky **die** rolls twice-keep-better wherever it rolls (travels); a lucky **slot** grants advantage to whatever rolls in it (furniture). Composes with the swap gamble (a lucky `?` rolls with advantage — the gamble's odds bend, preview-exact via the weighted fold) and with bonus dice per the die-primitive law.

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

**Scope ruling (owner, 2026-08-07):** *this tree touches dice-rolling and nothing else, ever* — no run-scale reach (frontier/voyage/ceremony rerolls are a different economy; the cross-scope door stays shut even at the keystone).

## Machinery notes
- Rides existing seams end-to-end: PRE_ROLL mask (Keep), POST_ROLL ops (Cull), REROLLED reactions (income for chip/proc effects — `cooldown_strike` is the reference impl), PROJECT_PATTERN (+N nodes), tokens (Lucky).
- Cull + Lucky compose: the lowest die rerolls with advantage if marked.
- Scope-segregation line extends here: Lucky competes for the same corners as marks and Max — three token types, two corner classes; portfolio placement is the skill.

## Sim requests (rule 4)
- Cull EV vs hand-size; Keep's churn reduction vs the fresh-hand anti-stagnation doctrine (does Keep make hands stale?).
- Lucky×Max×mark corner competition at 25/50/75 each — overwrite rates by build discipline.
- +N pattern nodes vs §5.3 additive discipline (flat adds are the safe shape, but sim the stacks: 1/3/6 copies each).
