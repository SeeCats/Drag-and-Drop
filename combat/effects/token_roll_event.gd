extends GameEvent
class_name TokenRollEvent

# Round start: every die-valued token (Mark, Anti mark, Volatility) is about to re-roll.
# Effects adjust the entries; the controller then rolls each: best of (1 + extra_lucky) draws, floored at 1 + floor_raise,
# kept at the old value when keep_if_lower and the new roll is lower.

## one entry per die-valued token: {token, row, index, floor_raise, extra_lucky, keep_if_lower}
var entry_list : Array = []
