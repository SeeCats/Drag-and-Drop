# Gear tier architecture — ladders, rare lines, pinnacles, and the four-boss floor spine (2026-08-25)

> **Author:** Design Claude + owner (owner rulings throughout; committed on "update the stuff we talked about").
> **Status: canon.** This doc is the gear loop's progression architecture. Per the **portability
> principle** (owner, 2026-08-24: *"if I ever make a different game the gear loop will hop onto
> that"*), everything here is **engine-layer and combat-clean**: it references combat only through
> the abstract interfaces "mod", "worn", "drawn", "boss kill". Numbers are unsimmed placeholders
> unless cited. Supersessions are listed in §11 — several standing rulings are amended here.

## 0. The thesis this serves

Owner, 2026-08-24: **"Crafting and getting the gear you want has always been the weak point of
honestly the entire RPG genre."** The genre's failure has two known ends: pure determinism kills
the chase (a shopping list, not a hunt), pure RNG kills authorship (a slot machine, not a craft).
This architecture is the project's answer, and the whole of it compresses to one law plus one
structure: **randomness may decide the speed of a pursuit, never its existence** (§2), expressed
through **ladders that only climb one rung at a time, banked only at marks** (§3, §8).

## 1. The problem chain (why this exists)

One design problem surfaced four times in different clothes, 08-24→08-25:

1. **Tier-skip:** demo draw weights 8/4/2/1 put a t4 in ~80% of runs (~6.7%/roll × ~24 rolls).
   "I want gear progression to go t1>t2>t3" is incompatible with rolled tiers at any weighting.
2. **The pity itch:** "a pity currency you can use at something sounds somewhat mandatory."
3. **Victory-whiff:** "there is a sourness that comes from failing to get a reward, but you did
   technically beat the game" — worse than losing, because a loss is attributed to yourself
   (actionable) while an unrewarded win is attributed to the game (learned helplessness).
4. **Collection-whiff:** "I beat the game, but I cannot get the gear I wanted is a thing in my
   game" — the campaign is finite but the chase could roll a permanent zero.

Common root: **somewhere in the loop, a player could pay real effort and roll a zero.** Every
ruling below is the same move applied at a different layer: keep the dice on *what shows up*,
never on *what effort pays*.

## 2. LAW — offers, not payouts

> **All randomness lives upstream of commitment. A completed kill pays exactly what was
> previewed. The game may randomize what it *offers*; it never randomizes what it *pays*.
> RNG decides the speed of every chase, never its existence.**

This is §3.4's "never lie about a number" extended to rewards: never gamble a number after the
player has paid the cost. Random-before-the-attempt is a hunt; random-after-success is a slot
machine. (Natural experiment: Monster Hunter's deterministic parts economy is beloved; its one
RNG-after-kill element — rare gem drops — is the community-named hate object, "desire sensor."
Same game, same monsters; the only variable is whether a kill guarantees progress.)

Corollary (collection level): **every piece has a readable, finite path.** Board/offer randomness
affects how fast you meet the mark; it may never make a piece unreachable. Challenge-gating stays
legal ("requires the floor-3 version") — skill-gated is self-attributed; unbounded-dice-gated is
forbidden.

## 3. LAW — the tier ladder (supersedes the demo's rolled tiers AND the same-day "always-t1" draft)

> **Offers are per-name held+1. No same-tier duplicates are ever offered. Rooms cap at t3.
> The boss is the sole gear source, the sole banking event, and the sole t4+ source.**

- **held+1:** a name you hold at t*n* (worn gear or a mod gained this run) can be offered at
  t*n+1* — never at t*n* (no raw dups, owner ruling) and never higher (no skips). An unheld name
  is offered at t1. Sequence t1→t2→t3 is structural, not tuned.
- The **drop spike stays legal**: seeing a t2/t3 in an offer is exciting, but it can only ever be
  a rung you earned. Slot-machine dopamine without the slot machine.
- **Loadout is draw-shaping (the intent channel):** walking in wearing banked t2 X makes t3 X
  offerable this run. Choosing your kit chooses which names can climb high. In-draft-roguelite
  terms: intent is served *before* the run (loadout, bounty choice, forge); the draw stream stays
  adaptation-only and owes you nothing (the StS/Balatro adapt-don't-script skill survives intact).
- **Late-run stranger-t1 chaff** is accepted (normal draft consolidation; the reroll ration §10
  prices the escape) — and is later re-fixed for veterans by the engine/fuel economy (§7).

## 4. LAW — wearing gates

> **All spawn gates read the worn loadout, never the collection.** Rare lines spawn because you
> *wear* the family's normal t4 (§5). Keystones spawn because you *wear* X rares; duos because you
> *wear* both named t4 rares (§6). Co-equip of normal + rare of one family is legal (owner ruling)
> — different names, so same-name-highest-wins never fires; the price is the slots.

Slot scarcity makes every gate a loadout commitment ("unlock runs"), the bank never becomes a menu
of passive flags, and everything still happens inside runs. Fiction: mastery is *practiced*, not
owned — the hunter wears the proof.

## 5. Rare lines — the constellation fork (owner reframe, supersedes the brief "t5/t6" draft)

**Structure:** a family's ladder does not extend past t4 — it **forks**. Wearing normal t4 X
unlocks the spawning (at t1, in rooms, floor-2+ per §8) of X's **rare lines** — *sibling* mod
names, each climbing its own t1–t4 on the standard ladder (§3). Example: t4 Mark-apply unlocks
rare **Mark-dice-size**, mark-duration, mark-spread… Each sibling is typically a **meta-mod** on
the family's own verb.

- **Why fork, not t5:** the "open a new dimension" trick works exactly once per line — there is no
  sane dimension-of-Mark-dice-size (owner: "I can pull off a t5 being a different dimension once.
  but never again"). The recursion was the wrong shape: **depth converts to width at the fork.**
  "What comes after rare t4?" = *the other siblings.* Nothing recurses; every pursuit terminates.
- **Dimensions live in rare lines and scale across their own band** — duration, targeting, scope,
  trials, trigger-timing (closed vocabulary ⚑, the speed-tag move re-applied). No unpriced cliff:
  rare Mark t1 = short duration → rare t4 = long. Sim evidence that dimensions out-value magnitude
  (hence the gate): lucky targeting random 14.5% → slot 19.0% → lowest 21.8% clears; mark t4 28.6%.
- **Scope defaults to the summit** (heuristic, not law): scope multiplies where other dimensions
  deepen — Maximum-on-a-slot-class effects sit at the top of a rare band, not its entry.
- **Rarity is the right grammar:** tier numbers mean *bigger*; a rarity border means *other
  rules*. Players already speak this language.
- **⚑ Mark rebase (Code sim flag):** under this law, current mark is misfiled — a low-band-priced
  mod carrying a rare-band dimension (duration) innately. Rebase: low-tier mark goes instant;
  persistence becomes its rare line. (Retroactively explains both the 28.6% outlier and the owner's
  08-24 "marks should be far harder to make than lucky.")
- **Ladders end on purpose.** Terminal, visible goals that complete are the design's own doctrine
  (Kangwon Land finding, `design-lineage-2026-08-16.md`): completion satisfies and stops the
  grind; infinite verticals are the compulsion treadmill this project refuses. Endgame breadth is
  **horizontal** — more families, more sets — the kompu/constellation model landed in mechanics.

## 6. Pinnacles — keystones and duos (the third layer; gates on worn collection-state, no recursion)

- **Keystone:** spawns only while **wearing X rare mods** (count-gate, family-agnostic — the
  path-agnostic milestone). ⚑ X first-pass: 3 (= a full loadout of rares; self-limited by slots).
- **Duo:** spawns only while **wearing rare A t4 + rare B t4** (pair-gate — the directed chase).
  **Curated, never combinatorial**: author only the pairs whose verb-combination earns it
  (Hades duo-boon model); an absent pair is legal.
- Both are **tierless and boss-only** (pinnacles don't ladder — laddering them would restart the
  recursion question) and sit **off the proc-pricing curve** (earned-exception regime, same class
  as tree keystones). **⚑ naming:** "keystone" now names the pinnacle class in both tree and gear
  — unified on purpose; players learn the word once.
- **Duos self-price:** two families worn at rare t4 = two fuel problems (§7) in a loadout already
  spending two slots on the gate. The off-curve power arrives pre-taxed.
- **Gates are shown** (full-information doctrine): the codex states unlock conditions explicitly
  ("worn: 3 rares → keystone unsealed"). Hidden unlocks are where collection games traditionally
  lie; never-lie is the brand. The visible gate is also the next terminal goal, always in view.

**Full ladder, final shape: normal t1–t4 → fork → sibling rares t1–t4 each → pinnacles.
Every gate worn-state, every pursuit terminal, t4+ boss-only, nothing recurses.**
Do not add layers past this — the architecture is closed by design.

## 7. The engine/fuel economy (owner observation canonized: normals are the multiplicand)

Lifecycle fact: normal-tier mods start as the whole game, sag mid-game, and **return to demand**
once the loadout fills with rares/keystones — because rares are family-locked meta-mods that need
their base verb *happening*. Mark-dice-size is worth nothing without mark-apply.

> **The bank holds engines; the run supplies fuel. Player output ≈ worn × drawn.**

- Solves veteran dead-draws **endogenously**: a veteran wearing the mark constellation wants
  mark-apply t2 from a room more than a newcomer does. No weighting hacks, no pity smoothing;
  room relevance regenerates from the loadout itself. Different engines want different fuel →
  run variety per player. The bank can never play the run for you.
- **The guaranteed-fuel slot is legal and double-pays** (owner: "I would honestly sacrifice a
  keystone if I was buildcrafting"): wearing normal t4 X both feeds the engine *and* keeps X's
  rare line spawning (§4). Loadouts drift fuel→engine as constellations complete — an account
  arc no rule has to push.
- **Applier count names the archetype** (owner: "how many appliers are you willing to bring"):
  **deep mono** (1 applier + siblings, max consistency) / **splash** (2 appliers + 1 engine) /
  **rainbow** (all engines, drawn fuel only — highest ceiling, drought-mortal).
- **⚑ LOAD-BEARING NUMBER: loadout slot count.** At 3 slots rainbow barely exists; at 5 mono
  stops costing anything. Do not pick by feel — first thing to sweep when sims can run loadout
  arms. **Balance target for Code: neither guaranteed fuel nor stacked engines may dominate** —
  the healthy equilibrium splits players on risk preference. (Sweep fuel:engine 3:0/2:1/1:2/0:3,
  clear-rate mean vs variance; plus fuel-drought idle-rate for engine-heavy arms.)

## 8. The four-boss floor spine (boss_n = boss killed at floor n; assume up to boss4)

Rejected shapes (owner + analysis): *gear only at boss4* (concentrates the whole gear story in one
roll at max stakes — die on floor 4, four floors unpaid; also "the journey of the run is a gear"
demands the journey pay in gear) and *chance-to-elevate at boss2–4* (run reads as ruined at floor 1
if boss1 rolls wrong). Both fail the same way: one boss's roll owning the run's gear narrative.

> **Every boss banks its own piece. Floor depth maps to rung height. Elevation is structural:
> held+1 IS the elevation mechanic.**

- **Bands (⚑ hard caps, first-pass):** boss1 ≈ t1–t2 · boss2–3 ≈ mid rungs · **boss4 = the sole
  t4 (and pinnacle) source — "the final mark."** Hard caps preferred over soft rolls: legible, and
  they protect the boss4 summit moment.
- **Banked gear is equipable immediately, mid-run** (owner-confirmed via package): the chain
  bank t3 at boss3 → wear it → boss4 can show the t4 works inside one run. Fiction: skin the
  mark, wear it.
- **Boss1 is a fork, not a prize:** bosses 2–4 roll bounties from the *entire* climbable set, so a
  wrong-name floor 1 is a detour, never a verdict — and taking boss1's piece visibly shifts the
  downstream pools **and** the downstream fights (carried gear alters floor-2+ bosses — standing
  08-24 ruling). The floor-1 choice is choosing the run's story. ⚑ ui-spec: preview (at least
  coarsely) how taking the boss1 piece shifts later bounty pools.
- **Deep floors carry the juice, deliberately** (owner: "floor 2,3,4 are prolly going to be the
  juicier mods. I want that to matter"): three wired channels — (a) **qualification**: in-run mods
  count for held+1, so deep room mods are what makes you bounty-eligible at boss3/4 within one
  run; (b) **banded access**: floor 1 rooms cap t2, floor 2+ cap t3; rare-line t1s realistically
  appear floor 2+; pinnacle drops with gates met are deep-floor events — map facts the player can
  plan around, per full information; (c) **the extraction dial**: deep juice is the priced
  temptation past every safe exit, against the pool clock.
- **SECURE-ON-BANK (amends §1.4.4's carried-not-banked parenthetical):** a boss kill
  **crystallizes permanently** — death on floor 3 costs the run (evaporating mods, the unfinished
  climb, the shot at the summit) but never the rungs banked at boss1–2. This is §2 holding: a
  completed kill's payment is never retroactively revoked. The bounded-loss law's *spirit* stands
  — loss is always this run's unbanked winnings — but banking events now occur mid-run, at marks.
  (Carry-till-extraction/Tarkov was considered and rejected: legal under self-attribution, but it
  re-opens the exact sourness this architecture exists to close. The pool clock supplies
  push-your-luck pressure without mortgaging the bank.)

## 9. Pity, resolved: no pity currency — payment structures instead

Ruling: **no generic pity/dust currency, ever.** Three grounds: (1) genre evidence — the closest
relatives (StS, Balatro, Into the Breach) ship without one; pity currencies belong to action
roguelites where meta-grind deliberately softens execution walls, and in a knowledge game they
corrode the read ("I'll grind stats until reading doesn't matter"); (2) a fungible
buys-anything wallet kills target-farming (why hunt *this* mark?) and is the proxy-currency
laundering structure (house law: no mixed wallets); (3) "pity" frames every payout as hush money
for a rolled zero — and §2 abolishes rolled zeros instead.

What replaces it, per layer: **the bounty gear is the guaranteed run-payout** (no cleared run is
ever empty — the headline reward is certain, only optional side-chases can whiff, and optional
chases are allowed to); **secure-on-bank** makes most run-ends chosen extractions, not empty
deaths; XP's spend-sink is the passive/dice tree (a currency with a sink is not a mute bar);
and **destination-level ⚑: the parts/forge channel** — kills drop the mark's parts *every kill,
visibly* (loot moment, not progress bar; MH grammar: parts are the bounty, never pity), forge
consumes parts → the exact piece, the guaranteed-existence path under §2's corollary.
Mark-specific parts are the gate; a small generic filler material is legal (MH ore) because
generic never *substitutes* for specific — no laundering. **Never pity-time the dups**
("guaranteed dup every N rooms" teaches counting draws instead of reading offers).

## 10. The reroll ration (gear offers)

- **Per-floor fixed allotment** of offer rerolls; refresh at floor boundaries (spend-it-or-lose-it
  beat); **rerolls the whole offer, never one card** (per-card = crank-until-it-pays).
- **Never bought or sold with info** — tax the bar, not the wallet; a fixed non-convertible ration
  is ammunition, not a second wallet. No-mixed-wallets survives.
- **Reroll-as-mod rejected** (layer violation): a meta-economy object in the combat layer —
  unpriceable under proc-pricing, tier-ladder-incoherent, welds the layers the portability
  principle separates. Where meta-agency belongs as progression: **Cindy's tree** (fortune wing) —
  "+1 floor reroll" node candidate ⚑.
- Supersedes §8.6.9's "⚑ reroll currency (lean: token family, cheap tier)".

## 11. Supersession ledger (this doc's casualties — recorded, not hidden)

1. **§8.6.17 six-tier convention (2026-08-16): FULLY superseded.** Structure is now two-band ×
   two-line: normal t1–t4 → sibling rares t1–t4 → tierless pinnacles. The *spirit* survives
   (terminal per-name pursuit, transformation payoff, goal legibility); the arithmetic doesn't.
   Payoff-at-3 needs no authored spike (t3 = the first bankable rung feels big for free);
   payoff-at-6 = the constellation/pinnacle summit. Band-vs-tier pin resolved: floors band by
   rung caps (§8), tier is the internal ladder.
2. **Demo's rolled tier draw (8/4/2/1, dup-as-upgrade arbitration): superseded** by §3.
   Arbitration-on-dup dies with raw dups (owner ruling — no same-tier offers exist at all).
3. **§1.4.4's "carried, not banked" mid-run parenthetical: amended** by secure-on-bank (§8) —
   banking events occur at boss kills; bounded-loss law's spirit intact.
4. **"One extracted item per run" reward density (§1.4.2): amended** — up to one banked piece
   *per boss* (≤4/run). Still ~an order of magnitude below ARPG norms; the watching-it-assemble
   arc now happens per-floor.
5. **§8.6.20 bounty presence-guarantee: superseded** (pending-queue ruling, 08-24) — the bounty
   is **the whole reward**, previewed exactly, granted on kill; no post-boss choice. Known-gear
   bosses are demo-canon now; forge-vs-hunt dual channels are the destination.
6. **§8.6.9 reroll-currency lean: superseded** by §10.
7. **§1 posture (portrait/one-handed/mobile-first): superseded at presentation level** — see the
   §1 GDD note this commit (Steam-first; landscape-first; hover verb; Deck carries the
   "great on mobile" DNA; portrait becomes the mobile port's layout, later, on the Balatro path).

## 12. Code flags & sim requests (when the systems exist in build)

1. **Draw policy rewrite:** offers computed from held state (per-name held+1; rooms cap by floor
   band; no same-tier offers). The 8/4/2/1 table is deleted, not re-weighted.
2. **Boss bounty:** rolled from the climbable set, previewed exactly, granted on kill, banked
   permanently, equipable immediately. Bounty reroll: one re-mark per boss (existing §8.6.21
   pricing pattern).
3. **Mark rebase sim** (§5): strip innate duration → instant; re-price; duration returns as the
   rare line.
4. **Loadout arms** (§7): slot-count sweep; fuel:engine ratio arms; drought idle-rate;
   duo/co-equip stacking check.
5. **Era-tag the run log** (still owed): `"mode"` + build stamp.

## 13. Open pins ⚑

Dimension vocabulary (closed list + per-family assignments) · loadout slot count · keystone X
(lean 3) · curated duo list · rare-line visual grammar (rarity border, ui-spec) · boss band caps
(hard, exact values) · parts/forge scoping (destination; not demo) · Cindy reroll node ·
downstream-pool preview treatment (ui-spec) · pinnacle codex page (ui-spec).


---

# AMENDMENT — the heist reconciliation (owner rulings 2026-09-01→06; canon)

Supersedes within this doc: §8's per-boss item banking and instance-level secure-on-bank; §11.4's
per-boss reward density. The tier ladder (§3), wearing gates (§4), rare lines (§5), pinnacles (§6),
engine/fuel (§7), offers-not-payouts (§2), and no-pity (§9) all stand — re-aimed as follows.

1. **Three layers — permanence moves from the instance to the pool.**
   - **THE POOL (account, permanent):** a boss kill unlocks its mod into the offer pool at the
     earned tier. Never lost. §2's guarantee ("RNG = speed, never existence") lives here alone.
   - **THE ITEM (run, at risk):** assembled during the run from offers drawn out of your own pool;
     **banked on extraction, forfeit on death.** The original §1.4 bounded-loss law restored pure —
     death takes what the voyage gave, never what you own; what you own is unlocks, not instances.
     This refills the extract-or-push wager the 08-25 secure-on-bank had emptied: real teeth
     (a carried item with boss mods is scary cargo), bounded pain (existence never rolled).
   - **THE RUN = THE HEIST:** jack in knowing the target list (pool + previewed marks); the game is
     engineering the dive where the right mods land on the right base — and getting out.
2. **Grant split:** floor bosses grant **mods, powerful by law** — legally above the room
   proc-curve (earned-exception regime; priced in a mark's death + a successful extraction, not
   stat budget). **The item-granting boss alone grants the item** (the vessel the run's work
   crystallizes into).
3. **Info = targeting.** Pool surplus above the survival floor buys **boss rerolls** (§8.6.21
   re-mark as the aiming mechanism). Hunting well = casing the joint = purchased pickiness at the
   summit, spent against the rising floor. Skill converts to desire-satisfaction through an earned,
   priced, visible mechanism — the structural opposite of the desire sensor; mechanics-is-the-myth.
4. **Meta-tree depth node.** WHICH floor's boss grants the item is a **respeccable node on the
   meta progression tree** (Atlas-class format tree): new accounts start at floor 1 (complete
   ten-minute heist loops, tier ceiling phases in structurally), deeper specs = longer acquisition
   second acts = bigger reroll budgets at the summit. **Unspec free ⚑** (a respec cost re-creates
   the session-length ratchet). Format-support nodes (shallow-build / deep-build) are future tree
   content. Fiction: clearance descent through privilege rings — the architect's syllabus.
5. **Watch-items:** rebuild-tax on deep deaths (the forge channel doubles as deterministic
   re-installation of unlocked mods at cost — "heist = fast and fun, forge = certain and priced");
   shallow-vs-deep contract pricing so quick loops don't out-farm the real chase ⚑.
6. **Pins ⚑:** item socket count (lean ~4); the dock stake returns as the run's declared base;
   tier lives on mods — the item is the vessel.
