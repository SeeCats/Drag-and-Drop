# Dice grammar v2 — array dice + stage pipeline (2026-09-25)

Supersedes "+1 face" language everywhere. Modifiers are operations on a multiset.

## 1. The die

- A die is a **multiset of outcomes**. Base: `[1,2,3,4]`. A roll is a uniform pick.
- The array is the odds. Preview-exactness is read, not promised.
- Innates (fixed per element, take their verb's stage like any other op):
  - **RED** · remove all 1s → `[2,3,4]` · mean 3.0 · the floor die. Family = threshold procs ("if roll ≥ A"). Ignite is a payload, not the family.
  - **GREEN** · ×2 the highest → `[1,2,3,8]` · mean 3.5 · the spike die. Highest EV *and* ceiling; its cost is reliability (50% ≤ 2). Priced as a ceiling die.
  - **BLUE** · innate Lucky (roll twice, keep higher) · mean 3.125 · the smoothed die. Innate ≠ token: never expires, doesn't fire token effects. Stacking = best of (1 + innate + tokens).
- Dual-element dice = two innates at two stages (Red-Green `[2,3,8]`, mean 4.33). Rarity band, not starter.

## 2. Pipeline — six fixed stages

```
ADD → REMOVE → MAP → COPY → MULT → FINAL
```

- ADD · insert elements ("add [1,6]"; multi-grants carry a tax element)
- REMOVE · delete by selector ("all 1s", "lowest", "all odds")
- MAP · +N to a selected element ("+2 highest odd")
- COPY · duplicate a selected element (cap 2 — ⚠ define: 2 copies or 2 instances)
- MULT · ×N a selected element (Green innate lives here)
- FINAL · shape-conditional ops that read the finished array ("if length ≥ 6 …")

Rules:
- Stage is derived from the verb. Nothing per-mod to author or memorize.
- Gear and run mods share one pipeline. Run mods are never reorderable. **Re-staging gear is a veteran unlock**; an adjusted stage is shown on the card. (MULT-last is already default; the unlock's real content is MAP↔ADD: spike vs double-top.)
- Innates take their verb's stage, no special case. Consequence: Red's remove-1s is a standing filter (add-[1,6] on Red is always +6); Green's ×2 lands last and doubles the best element you ever add.
- Add-before-multiply: MAP precedes MULT (+2 then ×2 = 12, not 10).
- If "speed" already names trigger-resolution order in the GDD, this is **stage**, not speed.

## 3. Inside a stage — no order exists

1. **Merge identical mods into a count.** remove-lowest ×2 = "remove the 2 lowest". +1-highest ×2 = "+2 highest". Repeats of positional ops stack.
2. **Distinct ops apply simultaneously on the stage's input array.** REMOVE = union of selections · MAP = sum on shared targets · MULT = product.
3. Positional selectors (lowest, highest, second-highest) take **one** element. Value selectors (all 1s, all odds) take **all**.
4. "Second highest" = sorted position, not distinct value. `[1,2,3,4,4]` → 4.
5. Ties are free: it's a multiset, removing either 4 is the same array.

Repeats: idempotent ops (remove all 1s) are dead on repeat; additive ops stack. If ADD repeats should also feel bad, that's a drop-table dedupe rule (don't offer what's owned), not an ordering rule.

## 4. Hybrids

A hybrid is a **card, not an op**. Each clause goes to its verb's stage and merges with identical ops there.

- "Remove highest, then ×2 highest": REMOVE + MULT. `[1,2,3,4]` → `[1,2,3]` → `[1,2,6]`. With add-6: chops the 6, doubles the 4. Intent survives because REMOVE already precedes MULT.
- **Naming gate: clauses must read in stage order.** "×2 highest, then +1 highest" is not a legal card (stages would run it as +1 then ×2 and the name would lie).
- Hybrid ×2 + Green innate ×2 merge to ×4. Price tag, not bug.

## 5. Result-stage mods are procs

After the roll, a mod may only be **a condition + a flat payoff**. Conditions: on the roll ("if odd", "if ≥ A") or on the action ("if swapped / rotated / passed this turn"). Never a per-element remap. (STEP is out: under a swap it previews as a histogram, not a chip.)

- Preview under swap, per chip: `(elements satisfying condition) / (array length)` + payoff. Read off the array; never-lie for free. Denominator is array length, not 6.
- Multiple procs = multiple chips, each with own odds. The lethal marker does the combined per-element math it already does for "GAMBLE LETHAL k/N".
- Action conditions are 1/1 once staged → flat +N chip.
- Red's innate raises k/N for Red's own threshold procs. That's the thing to *see*.

## 6. Collapse

A 1-element array is legal. Zero-variance is a build you pay 3–4 mods for. Note Red gets to `[4]` in 2 acquired mods (innate + remove-lowest ×2); either Red's privilege or price remove-lowest higher on Red. Lucky and COPY do nothing on a constant, so Red is the only collapse element.

## 7. Display

- **Loadout screen**: full array, numerals, live histogram as gear is re-staged. This is where element identity is *seen*.
- **Combat die zone**: no numerals (zone too small). Spike-test candidate: 4–6 bar sparkline, no letters. If it fails the flash test, the zone shows nothing extra.
- **Inspect, not hover** (controller / touch): shows the full outcome list. Nothing decision-critical lives only there: lethal marker and per-proc k/N stay on-screen.

## Open

- COPY cap 2: copies or instances?
- FINAL stage semantics (what may a shape-conditional do?).
- Green pricing vs Red/Blue at equal rarity.
- Notebook p4–7 untranscribed.
