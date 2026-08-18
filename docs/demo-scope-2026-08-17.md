# Demo scope — the one-day dabble build (2026-08-17)

**Author:** Design Claude + owner. **Audience: the owner only** — this is a playable demo for the designer to dabble with, not a proto, not a playtest build, not public. Deadline is today by owner fiat. **Number honesty:** every number below is an unsimmed placeholder — legal here as an explicit exception to §7.8's sim-first rule because the sole player IS the designer and the build is itself the sense-gathering instrument. Nothing in this doc is canon; it cites canon.

## The one-sentence build

**The existing combat gauntlet, wrapped in the minimal hunt loop: between fights, pick 1 of 3 room cards; a pool number with a previewed leak; reach X → boss; kill boss → run complete; pool 0 → forced end.**

## IN (build in this order — each step leaves a runnable game)

1. **Frontier cards.** On victory, instead of auto-respawning `Encounter`'s next monster: show **3 cards**, player taps one. Card types v1: **Monster** (shows monster + info payout) and **Boon** (grants one existing relic `.tres` via `EffectHost.add` + small info). Reuse existing scenes/UI wherever possible — cards can be three buttons with labels; legibility over beauty.
2. **The pool + the leak + the floor (§8.4 rev 2 — retuned from the first dabble, 2026-08-17).** One integer HUD label + a floor readout. Leak is **flat fluctuating**: `randi_range(1, 3)` every room, previewed at card-offer time (never hidden). **The pursuit floor rises** on a visible schedule: floor after room i = `i*(i+1)/2` (1, 3, 6, 10, 15, 21…), next value always shown. Pool < floor → forced-extraction screen. ~~Accelerating leak~~ killed by play: certain escalating confiscation reads as punishment (tax the bar, not the wallet).
3a. **The bounty (added 2026-08-17, owner):** the boss card shows a concrete reward mod (drawn at floor gen), granted on kill — testing the fear+greed pull (§8.6.20).
3. **Threshold + endings.** Pool ≥ X → the boss card replaces one offer (player takes it when ready — or immediately; simplest legal version: boss card appears alongside two normal cards). Boss kill → run-complete screen (text is fine: "extracted — run summary: rooms, final pool, HP"). Pool ≤ 0 → forced-extraction screen. LOSE stays terminal as today.
4. **Dice identities hack (§3.2).** Per-die roll ranges without the Die-object migration: RED rolls 2–4, GREEN 1–6, BLUE 1–4 keep-best-of-2. Acceptable hack: three constants/branches at the roll site + `reroll_slot`; skip preview-fold correctness today (known-wrong preview on BLUE swaps is accepted for the dabble — log it as debt). If this fights the migration plan, CUT it rather than half-migrate.

## First-pass numbers (placeholders)

- Dossier (starting pool): **10**
- Threshold X: **30**
- Monster room payout: **6–10** (exact number on the card)
- Boon room payout: **0–3** + one relic grant
- Leak: **rand(1, 3)** flat, previewed · Floor after room i: **i(i+1)/2**, next value shown
- Boss: **Slimeboss scene as-is, single life**, HP bumped to ~35 (placeholder)
- Expected shape: fight-heavy routing finds the boss around room 5–6; boon-greedy routing flirts with a cold trail. Balance will be skewed (identities cut the damage ceiling 36→24 and monsters are epoch-1-tuned) — **that skew is data, not a bug to fix today.**

## OUT (no exceptions today)

Ceremony/vessel/extraction drafting · descent/floors · shops/hunters/blood/heals · sale-noise (nothing sellable exists) · hazards/juicing · tier ladders · speed tags (acquisition order stands in, per Code's current truth) · None tree · Slime 2 / multi-life · teaching/onboarding · silhouette art · §2 fiction (title screen text at most) · any new mod content beyond existing `.tres`.

## Cut order if the day runs short (drop from the top)

1. Dice identities hack (item 4)
2. Boon cards (all-monster cards)
3. Leak randomness (fixed leak = i)
4. Floor: the existing gauntlet + a decorative pool counter — still ships, still dabbleable.

## Debt this creates (log, don't fix today)

BLUE swap-preview folds 1–6 (wrong); monster tuning pre-rebase; boss placeholder; frontier UI is programmer-art; run doesn't persist. All known, all accepted.
