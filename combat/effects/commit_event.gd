extends GameEvent
class_name CommitEvent

# The turn was committed with an action.
# Effects ACCUMULATE onto the event and the seam applies (clamped, logged) — which also makes the preview free: dispatch the same event shape and read the accumulator without applying.

var action : Dictionary = {}
var hp_delta : int = 0        # player HP change (heals positive); seam applies + logs actual
var monster_damage : int = 0  # commit-time damage to the monster (blasts); seam applies + logs actual
## per-round token payouts the interpreters record so suffixes can scale them
var ignite_tick_list : Array[int] = []   # one entry per Ignite tick dealt this commit
var detonation_list : Array[int] = []    # one entry per Resonance detonation
## commit damage by the family that paid it (glyph id → amount); the Deal line draws one icon term per family (owner 12-21)
var payout_by_glyph : Dictionary = {}
## the monster's HP when the commit fires (Volatility finisher's lethal check)
var monster_hp : int = 0
# Owner 12-23: "the commit's tokens land first, then everything reads that board once." A commit dispatches COMMIT twice:
# the placement pass (followup = false: generators, token placers and Resonance spread stage writes; nothing pays), then,
# after the writes land and the swap reroll, the payout pass (followup = true: every payout reads the final board once).
## true on the payout pass (the name dates from the 12-21 two-pass design)
var followup : bool = false


## Action condition: "" matches any committed action.
func _conditions_pass(effect: Effect) -> bool:
	return effect.condition_action == "" or effect.condition_action == action.get("type", "")


## Adds commit damage to the monster and credits it to a family's icon.
func add_payout(glyph_id: String, amount: int) -> void:
	monster_damage += amount
	payout_by_glyph[glyph_id] = payout_by_glyph.get(glyph_id, 0) + amount
