extends Label

# Title label: the big line of the two-line title (title screen mock 12-23; "K CUP" sits above it in TitleSmall).

const TITLE := "DAEMON HUNTER"

## Sets the menu title text.
func _ready() -> void:
	text = TITLE
