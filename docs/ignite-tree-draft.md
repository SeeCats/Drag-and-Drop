# Ignite tree draft (catalog #4 — the fire / the swarm tree; machinery probe, house format)

**Author:** Design Claude + owner, 2026-08-07. **Status:** first-pass; numbers placeholder, laws canonical. ⚑ names pending (naming gate).

**The ignite token** — the game's first **damage token** and first **player-owned enemy-board family**: lives on a monster chip (BASE/MULT/ANTI = its three positions, §6.3), deals **1 damage per turn** while alive (pips = damage), corner grammar. ⚑ duration pin: lean ×2–3 (a fire burns out); owner may prefer ×∞ (burns until doused). Dies by expiry / **overwrite** / consumption; the boss life-break wipe kills it (canon).

**Ignition (owner's spec, corrected):** condition checked **at commit** — *your BASE slot's value, or a RED die's value, at ≥6/5/4* lights the monster's base/mult/anti chip. Commit-time condition on the committed pattern/hand → rides the existing COMMIT/PROJECT seams, **preview-exact for free, no new engine seam**. Red-as-fire is the first element-conditioned mod family (fiction teaches).

**Tree identity — the swarm (owner):** ignite has **the most mods of any catalog, deliberately** — a wide shelf of kindred low-tier nodes: `{base slot | red die} × {≥6 | ≥5 | ≥4} × {monster base | mult | anti}`, each combination one mod (notation convention). "Stacking similar mods" is legal by construction — all distinct names, stacking as *coverage* (more live ignition conditions per round), breadth-directive clean. Collecting texture: crit hunts four elegant sources; ignite hoards a dozen cheap matches. Low individual value, high assembly value.

**Dispel warfare (the dividend):** igniting a chip **overwrites whatever token sat there** (newest-wins) — DoT and dispel are the same act; §6.3's counterplay channel gets its first content (burn Slime 2's doom marks off its chips). Two-way: the boss's re-buffs overwrite your fires back. Sacrifice feeds on deaths in both directions.

## Nodes (owner's set)

**Common — the swarm shelf** *(each combo = one mod; thresholds rank difficulty per target)*
- Base-slot ≥6/5/4 → ignite monster base / mult / anti *(three mods)*
- Red-die ≥6/5/4 → ignite monster base / mult / anti *(three mods)*

**Magic**
- **+1/+2/+3 ignite damage** (charge-scaled pips).
- **Searing** *(⚑ name; owner's mod, 2026-08-07)* — **your ignites also reduce the burning chip's stat by 1/2** (charge-scaled), **clamped at minimum 1** (1−1 → 1, never lower). Reduction applies while the token lives (token law: applies every round alive; pattern reads the reduced chip — preview-exact through the existing resolver). Turns fire into stat suppression: burn mult for fewer hits, burn base for smaller ones — the tree's defensive dimension, anti-adjacent.

**Keystone** — ⚑ unauthored.

**P/S ruling (owner, 2026-08-07):** *ignite rolls as both prefix and suffix* — the family straddles the spatial classifier (red-die conditions lean prefix, slot conditions lean suffix; enemy-board targets judged per node via the adjacency rider; family present in both pools).

## Machinery notes (Code)
- One token per chip: max 3 fires per monster; redundant ignition redirects to an unlit chip, fizzles if none (the spread law).
- Ignite ticks dispatcher-logged (validator: per-turn `delta_monster_hp`).

## Sim requests (rule 4)
- Condition-coverage curves: ignition uptime vs number of swarm mods held (1/3/6/9) — the assembly-value curve is the tree's whole pricing.
- Ignite-vs-ramp overwrite churn at bosses (who wins the chip war by archetype).
- +pips vs fight length (DoT value scales with the closing window — price against the ramp slope).
