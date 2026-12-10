extends RefCounted
class_name TokenWrite

# One pending "put this token there" — authored by effects onto an event, 
# applied only by the controller's one door.

enum Row {DICE, SLOT, MONSTER}
## used when a pip needs to be from a random dice. 0 if not needed
var pips_dice_size :int = 0
##Row {DICE, SLOT, MONSTER}
var row : Row = Row.DICE
## which index of the row it writes on
var index : int = 0
var glyph : Glyph = Token.NONE
var pips : int = 0
## rounds the token lasts; -1 (TokenIcon.INFINITE) = until overwritten or consumed (the default, GDD §5)
var duration : int = -1
