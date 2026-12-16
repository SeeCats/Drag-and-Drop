extends RefCounted
class_name TokenWrite

# One pending "put this token there" — authored by effects onto an event, 
# applied only by the controller's one door.

enum Row {DICE, SLOT, MONSTER}
## added to the glyph's die size for die-valued tokens (e.g. "+2 to max Mark pips")
var die_size_bonus : int = 0
## carried onto the token: flat bonus, payout multiplier, lucky rolls (set by appliers / death reactions)
var bonus_pips : int = 0
var bonus_mult : int = 1
var lucky : bool = false
##Row {DICE, SLOT, MONSTER}
var row : Row = Row.DICE
## which index of the row it writes on
var index : int = 0
var glyph : Glyph = Token.NONE
var pips : int = 0
## rounds the token lasts; -1 (TokenIcon.INFINITE) = until overwritten or consumed (the default, GDD §5)
var duration : int = -1
