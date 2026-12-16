extends GameEvent
class_name TokenDeathEvent

# A board token is about to die. Fired by the controller's write door before an overwrite lands (cause "overwritten").
# Overwrite rule (owner 11-12): reactions may pay damage, move pips, or change the incoming write — never add a token.

## "overwritten" (the only cause fired so far)
var cause : String = "overwritten"
var row : TokenWrite.Row = TokenWrite.Row.DICE
var index : int = 0
## the dying token's family and value
var old_glyph : Glyph
var old_pips : int = 0
## the token replacing it — reactions may change it
var write : TokenWrite
## damage paid to the monster by the death (Ignite backlash); the seam applies it
var monster_damage : int = 0
