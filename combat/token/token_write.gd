extends RefCounted
class_name TokenWrite

# One pending "put this token there" — authored by effects onto an event, 
# applied only by the controller's one door.

enum Row {DICE, SLOT, MONSTER}


##Row {DICE, SLOT, MONSTER}
var row : Row = Row.DICE
var index : int = 0
var glyph : Glyph = Token.NONE
var pips : int = 0
var duration : int = 1
