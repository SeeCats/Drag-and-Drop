# Run-log HP distributions — real play (2026-08-20)

**Author:** Design Claude (live-log analysis, owner-granted access). **Source:** `app_userdata/K CUP HUNTERS/run_log.jsonl`, 49 runs at read time (mtime 2026-08-20). **Method note:** the log mixes eras/modes with no tags — segmentation was inferred from `route` presence (voyage mode), `relics` (debug grants), and roster (Alien = pre-retirement). Era-tagging flagged to Code. Per rule 4, this file is the committed data behind any cited numbers.

## Segments
- **Debug/gauntlet era** (no `route`, relics 2–6, 08-16→17 + one-fight test launches): excluded.
- **Named diagnostics** (f=0 forced-extract tests, 18:36 dead-combo, 18:52 revive test): excluded.
- **Clean voyage segment** (route present, relics=[], post-retirement roster): the citable population.

## Clean segment: 10 runs — outcomes {'died': 3, 'cleared': 7}

| monster | n fights | mean | p50 | max |
|---|---|---|---|---|
| Ghost | 23 | 3.5 | 2 | 14 |
| Alligator | 19 | 2.6 | 2 | 9 |
| Slime | 9 | 8.9 | 8 | 19 |

## Findings
1. **Ghost's polarized teaching shape confirmed in real play** — p50 of 2 with a 14 tail: most reads succeed near-free, misreads are expensive. The intended turtle-teacher distribution, observed.
2. **The boss cliff is real but human-sized** — Slime ≈ 9 mean (~45% of the HP budget), 3 of 10 clean runs died there; humans with heals/routing far outperform every sim policy (best sim arm 33% vs real 70% clear).
3. **Max verification (owner claim: never lost with max):** runs 35/36/39 picked `max_placer_slot`, 3/3 cleared; boss cost 4/3/7 HP, Slime ×2 lives killed in 3–4 rounds each time. Mechanism: **max races the closing window** — guaranteed ceilings beat anti-mitigation where lucky's in-pool shuffle fails. Caveats: n=3, single night, run 38 cleared max-less. Pricing flag: likely the scarcest placer under the proc-pricing law; sim arm requested.
4. **Contamination caveat:** the earlier all-runs aggregate (deaths at Alligator, 39% mortality) was debug-era artifact — do not cite it.

