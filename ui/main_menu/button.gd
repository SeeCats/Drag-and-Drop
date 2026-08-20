extends Button

# Play button. The voyage scene background-loads while the menu idles, so the click doesn't pay it.

const VOYAGE := "res://voyage/voyage.tscn"


## Starts warming the voyage scene behind the menu.
func _ready() -> void:
	ResourceLoader.load_threaded_request(VOYAGE)


## Switches to the (usually already loaded) voyage scene.
func _on_button_up() -> void:
	get_tree().change_scene_to_packed(ResourceLoader.load_threaded_get(VOYAGE))
