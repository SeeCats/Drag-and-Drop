extends Effect
class_name NoneEffect

# The passive "none" (owner 12-31): what a gear pointer becomes when it finds nothing in the catalog (a retired or renamed mod, a missing chunk).
# Built by BoonCatalog._none(reason). It grants nothing and is never dispatched; its text carries the reason, so the gear screen tells a retired mod from a broken id.


## The card title.
func title() -> String:
	return "None"


## Never acts.
func effect(_event: GameEvent) -> bool:
	return false
