# Room book — epoch-2 room designs

**Author:** Design Claude + owner, started 2026-08-06. **Status:** concrete room content for the §8.4 dungeon (room *types* are canon in §8.4; this book holds the authored instances). Numbers first-pass per the balance-later convention. Uses the current gauntlet's **4 monsters** (`Encounter.monster_list`) as the fight roster until the epoch-2 bestiary (`docs/monster-book.md`) grows.

**Boon-type taxonomy (owner, 2026-08-06):** `hp · info · mark · max · ignite` — these are the build axes; room cards show the boon's **type, never the specific boon** (deepen-the-card fog grain). Routing by type = the player steering their own build growth; the frontier is the real tree.
- `ignite` is NEW — registered as the game's first **damage token**: glyph + pips (damage/round) + ×N duration, rides the token law unchanged (ticks while alive; dies by expiry/overwrite/consumption — sacrifice food; RED-affined). Family/tree to be drafted (catalog seed).

---

## Basic monster room (the workhorse — owner's spec, 2026-08-06)

**Card shows (full-information doctrine §6.1/§7.6):** the monster (threat preview) · the info parcel `{amount, shelf-life}` · the boon slot's **type glyph**.

**Content:** one fight vs. a gauntlet monster.

**On clear:** the parcel joins the portfolio; the boon resolves within its advertised type — **⚑ pick-1-of-3-or-skip within the type (Design lean, the house grammar + universal-skip law)** vs. a single take-or-skip boon (owner to rule).

**Authoring surface per instance:** which monster × parcel size/shelf × boon type. With 4 monsters × 5 types, the basic room alone yields 20 texture-distinct cards before numbers — the frontier's 3 offers stay varied off one template.

**Template notes:**
- Parcel size should correlate loosely with threat (bigger monster, better lead — fiction: dangerous ground, good intel), not tightly (loose correlation keeps room-picks from collapsing into a single value axis).
- Boon-type distribution is shaped upstream (voyage skew, hazard election) — odds rooms are **retired** (2026-08-06; their steering job moved into routing itself once boon previews got typed).
- **Frontier verbs (owner, 2026-08-06):** skip and reroll are standing options at every frontier (not rooms) — each costs a full tick (decay + floor), unbounded by rule, priced by the governor. Structural rooms retired with them.

## Elite room (owner's spec, 2026-08-06 — the fate room; absorbs the boss-dial duty)

**Identity:** *ordinary rooms build your run; elites bend your fate.* An elected hard fight (nastier rotation per §6.3, intensity spike per §7.4 — the card must LOOK like a decision) whose entire reward menu is leverage over the climax.

**Card shows:** the elite (honest threat preview) · fat parcel · the fate glyph.

**On clear, choose one — or skip (house grammar):**
- **Raise the boss** (+1 tier: threshold X up, breadth up — more drafted pairs, fatter descent dossier — draw-floor up via the window, which can evict low-tier mods: a real decision against your vessel, not a greed button).
- **Weaken the boss** (−1 tier: the salvage rung, reachable threshold, smaller pick).
- **Take a token** (ceremony/dock control — bans, rerolls, re-pair; §8.3's "earned via voyage activities" defined: this is the token economy's in-run income).

Dial bounds per §8.4 (first-pass ±2/floor). **The dial always costs an elite** — bending fate is paid in the game's hardest blood. Elites are rarer than basic rooms and never forced (the frontier always offers an alternative — elected difficulty). Fiction: champions/rivals — the boss's fate is negotiated over their bodies.

*(Supersedes the boss-dial monster room, same day — its duty moved here entire.)*

**Authoring status (owner, session close):** first elite rotations will be **gut-authored ("lucky guesses")** — legitimate per the balance-later convention; the sim prices them, playtest corrects them. Mechanics above are the design; every number is a guess wearing a placeholder tag.

## Campfire (owner's spec, 2026-08-06 — StS rest site, third-clock upgrade)

**Card shows:** campfire glyph · info parcel `{amount, shelf}`.

**Content (no fight):** choose ONE of three services — or skip (universal-skip law):
- **Heal** — restore HP (first-pass ~30% max; the §7.4 scarce-healing venue).
- **Upgrade** — fate offers **3 random vessel mods**; raise one a tier (tier-gated magnitude). May push a mod above the stake ceiling — legal, the lock glyph shows (live demo, uneligible to extract; window law, no special case).
- **Delete** — fate offers **3 random vessel mods**; remove one (drum purification; live power lost with it, definitionally — prune's price).

**Why it works:** StS's fire offers two clocks (heal vs power); this one offers **three** — HP, run-power, draft-quality — so the choice reads the run's state (hurt rests, healthy smiths, greedy purges). **Random-3 targeting is load-bearing:** full-choice curation would assist cherry-picking (§8.1: pruning scarcity is the balance knob); fate-offers-3 keeps curation partial — the ceremony's throttle grammar at the rest stop, candidates drawn from your own finds (authorship launders the randomness).

**Staging note:** the 3 candidates are pre-rolled and visible on entry; one choice commits (no mid-room reveals — the shop staging law's grain).

## The two shops (owner's split, 2026-08-06 — supersedes the 07-02 "crafting-operation vs run-boon" pair)

> **Re-based 2026-08-17 (§8.4 pool model + pivot):** the info economy is now a single pool with a previewed escalating leak (no parcels/shelf-lives — parcel-indexed offers become pool-appraised; hot money → sale-noise). Fiction re-skin: the broker and trader are **fellow hunters you meet on the floor** — recurring NPCs of the procedural frame. Details canonical in GDD §8.4; this book's mechanics otherwise stand.

**The broker (info shop)** — deals in secrets. Everything §8.4 specs: ~3 parcel-indexed offers, the HP⇄info exchange counters (guaranteed stock), affliction cleansing, the mod-*buying* counter (§8.1 broker laws), commissions delivery. Staged per the shop law.

**The trader (mod shop)** — deals in goods: **mod-for-mod barter.** Grammar borrowed from the broker: ~3 proposed swaps bound to your specific vessel mods ("our Y for your X") — recognize and pick. Rules: **both sides visible** (deterministic — the run-fixing venue; the trader trades certain, the ceremony gambles). Offers range from sidegrades to **strict upgrades — legal** (owner ruling, same day, overruling the within-tier restriction: the room IS the price — attempts-are-rooms §8.5, shelf-tick + floor-rise + a fight's rewards forgone; the campfire already sells tier-ups at the same price). Offer-quality distribution is a tuning surface, not a ban. Second disposal channel for junk: sell = hot money (broker), trade = mod value (trader). Dupes are tradeable (curation). Offered mods may exceed the stake ceiling — lock glyph shows, window law handles it.
