extends Effect

# Denies a verb while active.
# condition_verb picks which; a duration makes it a status (e.g. swap-lock = condition_verb "swap", duration 2).

## Vetoes the verb.
func effect(event: GameEvent) -> bool:
	var e : MoveEvent = event
	e.allowed = false
	return true
