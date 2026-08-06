# Design lineage & reception research (2026-08-06)

**Author:** Design Claude (three parallel web-research sweeps, owner-requested). **Purpose:** every borrowed part carries paid playtest debt — this memo maps our mechanisms to their nearest relatives (video + board games) and what reviews/postmortems say about them, so we inherit the lessons instead of re-learning them. Insights without data are claims; sources inline.

---

## 1. The information economy (decaying sole currency, rising floor, forced extraction)

| Relative | Mechanism | Reception verdict |
|---|---|---|
| **Invisible, Inc.** | Visible alarm tracker rises every turn; every extra turn is a priced bet | The most-praised rising-pressure system in the genre. Klei aimed for "movie-like tension" ([Game Developer deep dive](https://www.gamedeveloper.com/design/game-design-deep-dive-alarm-systems-in-klei-s-i-invisible-inc-i-)); praised because fully visible/predictable ([Pentadact](https://www.pentadact.com/2014-12-29-what-works-and-why-invisible-inc/), [PC Gamer](https://www.pcgamer.com/invisible-inc-review/)) |
| **FTL** (rebel fleet) | Advancing wall forbids farming | Design writing loves it; a real contingent hated it enough to mod it out ([Steam](https://steamcommunity.com/app/212680/discussions/0/558752450881435137?ctp=3), [Nexus](https://www.nexusmods.com/fasterthanlight/mods/6)). Forced-forward pressure splits by temperament — absorb the contingent with partial payout on forced exit |
| **Don't Starve** vs **Project Zomboid** (spoilage) | Food rots | Loved where counterplay is build-choice ([Klei forums](https://kleiforums.com/forums/topic/6049-food-spoilage/)); hated where it's upkeep chores ([Steam](https://steamcommunity.com/app/108600/discussions/0/4638240954399100321/)). Decay must generate decisions, never maintenance |
| **Robinson Crusoe / Dead of Winter / Frostpunk** | Perishables & drains | Attrition beloved as identity; the failure mode in physical form is bookkeeping overhead ([SU&SD](https://www.shutupandsitdown.com/review-robinson-crusoe-adventure-on-the-cursed/), [EOG](https://www.orderofgamers.com/dead-of-winter-review/)). Frostpunk: players love it *and* need breaks — sustained decay caps session appetite |
| **Animal Crossing turnips** vs **Destiny expiring currency** | Rotting assets | Turnips (in-run, opt-in speculation) = beloved ([Digital Trends](https://www.digitaltrends.com/gaming/how-to-play-the-stalk-market-in-animal-crossing-new-horizons/)); Destiny's expiring persistent currency = removed under backlash ([GamesRadar](https://www.gamesradar.com/games/destiny/facing-backlash-and-worst-ever-player-counts-on-steam-bungie-decides-to-remove-ill-conceived-destiny-2-currency-it-just-added-in-the-mmos-edge-of-fate-expansion/)). **Rot the run, never the meta** |
| **Cultist Simulator** | Everything decays, illegibly | Decay without legibility reads as arbitrary loss ([bit-tech](https://bit-tech.net/reviews/gaming/pc/cultist-simulator-review/1/)) |
| **Sunless Sea** (port reports) vs **Obra Dinn / Duskers / Outer Wilds** | Info as currency/progress | Fungible farmable intel curdled into the game's most-cited grind ([GameSpot user reviews](https://www.gamespot.com/sunless-sea/user-reviews/2200-12711762/)); info with *identity* (specific facts, narrative payload) is beloved ([PC Gamer on Duskers](https://www.pcgamer.com/duskers-review/), [Metacritic Obra Dinn 89](https://www.metacritic.com/game/return-of-the-obra-dinn/), [Game Developer on Outer Wilds](https://www.gamedeveloper.com/design/outer-wilds-critical-analysis)) |

**Nobody has shipped a decaying sole currency** (demurrage lives in economics — Gesell, Wörgl — not games). We are first; Sunless Sea's grind is the nearest cautionary data.

**Actionables:** floor meter with Invisible-Inc-grade legibility (exact expiry, projected crossing point) — canon-compliant (§7.6/§8.4). Forced extraction pays (fate's pair, never zero) — compliant. Portfolio never openable — compliant. **⚑ Parcel identity (Design lean, owner unruled): name the parcels** ("the beast's feeding ground · 30 · fresh") — the shop already binds offers to individual parcels; naming converts losing a number into losing a *lead* (Obra Dinn side of the split, and it's the fiction anyway).

## 2. The marriage draft (bestowed-identity RNG)

| Relative | Verdict |
|---|---|
| **KeyForge** | Bestowed identity was the charm (quirky unchangeable decks, anti-netdeck); permanence was the poison — the *purchased* deck lottery bred resentment, algorithm broke, game shelved ([tbgd postmortem](https://tbgd.blog/2019/05/17/keyforge-after-the-hype/), [Nerdlab design review](https://nerdlab-games.com/keyforge-a-game-design-review-of-the-unique-deck-idea/)). Bestowed identity delights per-run, wounds when permanent-and-paid |
| **Quacks of Quedlinburg** | The defense articulated: "every draw that busts you is the result of a bag you built" — **authorship of the pool launders the randomness of the draw** ([Meeple Mountain](https://www.meeplemountain.com/reviews/the-quacks-of-quedlinburg/)) |
| **Binding of Isaac** | Fate-given builds loved because sample is huge and a dud costs 40 minutes ([Steam threads](https://steamcommunity.com/app/250900/discussions/0/3732953219563357470/)) |
| **Borderlands guns** | Random assembly loved when parts change *behavior*, hated when stat-noise ("mark as junk" shipped as a feature) ([Shamus Young](https://www.shamusyoung.com/twentysidedtale/?p=15131), [GamesRadar/Gearbox](https://www.gamesradar.com/does-borderlands-3-have-too-many-guns-we-definitely-reached-a-threshold-where-it-doesnt-matter-how-big-the-number-is/)) |
| **PoE slamming / RoR2 Shrine of Order** | Fate-RNG on an expensive permanent item = "bricking," uniformly resented ([PoE forum](https://www.pathofexile.com/forum/view-thread/3570027)); the same fate-marriage as a cheap opt-in run gamble = beloved story generator ([RoR2 wiki](https://riskofrain2.fandom.com/wiki/Shrine_of_Order)) |

No published game **forces random pairing of drafted components as its core reward loop** — the marriage draft is genuinely under-explored territory; KeyForge is the nearest ancestor and it moved the RNG pre-purchase.

**Actionables:** render the drum as *your* finds at the ceremony (authorship visible at the pairing moment). Incommensurability law is load-bearing — sim-enforce that no two drafted pairs differ by mere percentage (Borderlands' line between quirk and junk). Our anti-KeyForge valves: pick-1-of-3 / partial gear / **upgrade-in-place** — note the valve depends on §3 below.

## 3. The molten stake (raid without the piece you're improving)

| Relative | Verdict |
|---|---|
| **Gloomhaven retirement** | Best-received self-handicap found: telegraphed, nothing destroyed, loss framed as *graduation* (new class unlock) — initial resistance converts to near-universal love ([Steam](https://steamcommunity.com/app/780290/discussions/0/3124911622551467541/)) |
| **Darkest Dungeon** (stress downtime) | Roster-depth consequence praised; time-cost implementation (filler grind) is the complaint magnet ([Steam](https://steamcommunity.com/app/262060/discussions/2/3128289322276020852/), [Metacritic users](https://www.metacritic.com/game/darkest-dungeon/user-reviews/)). Handicap must buy a *new puzzle*, never a wait |
| **Clash of Clans heroes** | Upgrade-takes-it-offline as pure time-gate: so hated Supercell sells its suspension as an event ([guide](https://www.ldshop.gg/blog/clash-of-clans/unlimited-heroes-event-guide.html)) |
| **Battle Brothers injuries** | Involuntary benching received as depth — the roster is stressed, the player isn't handicapped ([dev blog](https://battlebrothersgame.com/dev-blog-79-progress-update-injury-mechanics/)) |
| **BotW durability / Fire Emblem "too awesome to use"** | The hoarding pathology: players never voluntarily bench/spend their best thing ([TV Tropes](https://tvtropes.org/pmwiki/pmwiki.php/Main/TooAwesomeToUse), [Game Developer on hoarders](https://www.gamedeveloper.com/game-platforms/how-to-stop-making-hoarders-in-video-games), 52/48 GameFAQs split on BotW) |

**Actionables (both ruled 2026-08-06):** the **bounded-loss law** (§1.4) — death never takes what you owned at dawn; the staked base never boards (it's at the forge) and reverts unimproved on death. This is the anti-gear-fear / anti-hoarding guarantee; without it the upgrade-in-place economy dies of "too awesome to use," which would also close the anti-KeyForge valve (§2). The **ratchet** (stake tier buys entry floor + pool depth) is the positive incentive making molten runs *purchases*, not sacrifices — the Gloomhaven graduation frame. Our handicap is in-run tactical (a different fight, not a wait) — the Battle Brothers side of the line.

## 4. The dock ritual (job board, hazard consent, juicing, rerolls)

| Relative | Verdict |
|---|---|
| **Deep Rock Galactic** (hazards/warnings) | Consent-based difficulty with the reward math printed on the card = beloved, no-shame ladder; top tier openly un-balanced *because* opt-in ([OpenCritic 85/97%](https://opencritic.com/game/9436/deep-rock-galactic/reviews), [wiki](https://deeprockgalactic.wiki.gg/wiki/Hazard_Bonus)) |
| **Hades** (Pact of Punishment) | Modular named hazards > preset difficulty menus; bounty per new heat = standing economic invitation. **Texture hazards ranked above flat stat taxes** by players ([Siliconera](https://www.siliconera.com/hades-review/), [GameRant](https://gamerant.com/hades-pact-of-punishment-best/)) |
| **Monster Hunter** (quest board) | Target-first crafting is the canonical legible loop; RNG intruding on a *chosen* target (desire sensor, decorations) is the series' most persistent complaint ([Forbes](https://www.forbes.com/sites/kevinmurnane/2018/01/29/monster-hunter-world-a-guide-to-quests-and-the-gameplay-loop/), [Steam decorations debate](https://steamcommunity.com/app/582010/discussions/0/4513255804485531229)) |
| **Void Bastards** (target previews) | Preview-based selection praised; goes rote once archetypes are learned — previews must stay a *skill*, not a lookup ([PC Gamer](https://www.pcgamer.com/void-bastards-review/), [Game Informer](https://gameinformer.com/review/void-bastards/scavenging-the-fun)) |
| **Tarkov / Hunt: Showdown** | Carried-not-banked is the strongest tension generator in games *and* needs a loss floor (insurance / persistent unlocks) or gear fear curdles into not playing ([genre analysis](https://brainbound.blog/best-extraction-games)) |
| **Diamant / Deep Sea Adventure / Clank!** | Push-your-luck descent works when the risk is self-accumulated and visible (clank cubes, treasure weight, shared oxygen); score only on exit; loss returns to the game, never below the entry stake ([SU&SD](https://www.shutupandsitdown.com/review-diamant/), [There Will Be Games](https://therewillbe.games/articles-boardgame-reviews/7977-deep-sea-adventure-oink-games-review), [Casual Game Revolution](https://casualgamerevolution.com/blog/2019/01/clank-review-a-dungeon-crawling-push-your-luck-deck-builder)) |
| **PoE juicing / Torchlight Infinite** | "Danger mods gate reward mods" is the loved core; hated when pricing needs external spreadsheets — investment without a legible floor reads as gambling with fees ([PoE forum](https://www.pathofexile.com/forum/view-thread/3853605)) |

**Actionables:** hazard taxonomy = behavior changes only (canonized §8.4). Whole contract price on the voyage card — compliant. Watch-item: voyage-card combinatorial variety (tier × seed × biome × hazards) against the Void Bastards rote-ceiling. Ceremony-on-the-target is our one MH-lesson tension — bounded (pick-1-of-3, self-authored drum, never zero), but the §8.3 tripwire is the guard to watch.

## 5. Cross-cutting laws the evidence supports

1. Visible, predictable pressure is loved; opaque or clerical pressure is hated.
2. Decay generates decisions, never chores; rot the run, never the meta.
3. Authorship of the pool launders the randomness of the draw — show the authorship at the draw.
4. Bestowed identity delights per-run; it wounds when permanent-and-paid. Quirk must be behavioral, not statistical.
5. Self-handicap must buy a new puzzle, never a wait; frame loss as graduation. If a stake can be deferred, hoarding psychology says it will be — price deferral or reward staking.
6. Wagers thrill when bounded and self-inflicted: threaten this run's winnings, never the ability to sail again.
7. Consent converts difficulty into identity — name the pain, print the price, at decision time.
