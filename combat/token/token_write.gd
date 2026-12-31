extends RefCounted
class_name TokenWrite

# One pending "put this token there" — authored by effects onto an event, 
# applied only by the controller's one door.

enum Row {DICE, SLOT, MONSTER, MONSTER_SLOT}   # MONSTER = the monster's dice; MONSTER_SLOT = the monster's slots (owner 12-31, first used by Ignite)
## added to the glyph's die size for die-valued tokens (e.g. "+2 to max Mark pips")
var die_size_bonus : int = 0
## carried onto the token: flat bonus, payout multiplier, lucky rolls (set by appliers / death reactions)
var bonus_pips : int = 0
var bonus_mult : int = 1
var lucky : bool = false
##Row {DICE, SLOT, MONSTER, MONSTER_SLOT}
var row : Row = Row.DICE
## which index of the row it writes on
var index : int = 0
var glyph : Glyph = Token.NONE
var pips : int = 0
## rounds the token lasts; -1 (TokenIcon.INFINITE) = until overwritten or consumed (the default, GDD §5)
var duration : int = -1
## keep pips as written instead of rolling the glyph's die (Ghost's flat Anti mark 4)
var flat_value : bool = false
## where the write lands, in player words ("a random monster spot"); set by generators, read by the incoming preview
var target_text : String = ""
## log-only provenance (owner 12-21): the effect id that wrote it (stamped by EffectHost), the target rule, whether the cell was a roll, the glyph it overwrote
var source : String = ""
var target_rule : String = ""
var random : bool = false
var replaced : String = ""
