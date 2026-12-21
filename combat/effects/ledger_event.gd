extends GameEvent
class_name LedgerEvent

# The board's modifiers to the resolver's damage ledgers, gathered once per preview / commit. ALWAYS dry.
# compute_outcome reads the resulting dictionary (to_dictionary) so previews and the real resolve agree.

## Shield tokens' walls this round (host die's value + pips); Shield pierce multiplies this part only
var wall : int = 0
## shield granted this round by other effects (Anti mark aegis); lasts only this round
var shield : int = 0
## every Puncture's per-hit bonus (the interpreter sets puncture to the highest; Punctures stack sums them)
var puncture_list : Array[int] = []
## shield gained per player hit that Vuln doubles (Vuln bulwark)
var bulwark : int = 0
## how many of the player's first hits are doubled (sum of Vuln pips)
var vuln_charges : int = 0
## +damage on every landed player hit (the highest Puncture, or all with Punctures stack)
var puncture : int = 0
## the first N hits take Puncture twice (Puncture echo)
var puncture_echo : int = 0
## monster chips whose cut by the player's anti is doubled (Vuln exposure)
var exposure : Array = []
## unspent shield at round end deals this × leftover (Shield discharge); absorbed × reflect_percent / 100 is dealt back (Shield reflect)
var discharge_mult : int = 0
var reflect_percent : int = 0
## monster base armor / evasion left after the player's pierce / accuracy (set by the controller)
var armor : int = 0
var evasion : int = 0


## Projection-style dispatches are born dry.
func _init() -> void:
	dry = true


## The plain dictionary the resolver (and the run log) take.
func to_dictionary() -> Dictionary:
	return {"shield": wall + shield, "bulwark": bulwark, "vuln_charges": vuln_charges, "puncture": puncture,
		"puncture_echo": puncture_echo, "exposure": exposure.duplicate(), "discharge_mult": discharge_mult,
		"reflect_percent": reflect_percent, "armor": armor, "evasion": evasion,
		"vuln_before_armor": true}   # rule marker for the run log: rounds without it were resolved with Vuln after armor
