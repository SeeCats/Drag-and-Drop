@tool
extends Node2D
class_name StarfieldPC

# The void as a camera: stars in a shallow 3D field (screen = focus + f/z), so motion can PAN in
# any direction (near stars pass faster — free parallax) and FLY in/out of the screen (z_speed).
# Baseline = barely-drifting pan. speed_scale is the FSM tempo channel; combat_tint flips blue/red.

@export var animate : bool = true
@export var star_count : int = 140 :
	set(value):
		star_count = value
		_build()
@export var layout_seed : int = 7 :
	set(value):
		layout_seed = value
		_build()
## screen-space drift, px/s at depth 1 (nearer stars pass proportionally faster)
@export var velocity : Vector2 = Vector2(-3.0, 1.5)
## into/out of the screen: positive = stars blow past you (fly IN), negative = recede
@export_range(-3.0, 3.0) var z_speed : float = 0.0
## the vanishing point z-flight radiates from (put it on the Mark for a dive)
@export var focus : Vector2 = Vector2(960, 540)
## the FSM's tempo dial: multiplies all motion (crawl in planning, burst on commit)
@export_range(0.0, 20.0) var speed_scale : float = 1.0
## false = out-of-combat blue set, true = in-combat red set
@export var combat_tint : bool = false :
	set(value):
		combat_tint = value
		queue_redraw()
## global star size multiplier
@export_range(0.2, 3.0) var star_scale : float = 1.0 :
	set(value):
		star_scale = value
		queue_redraw()
## fraction of stars from the bright set
@export_range(0.0, 1.0) var bright_ratio : float = 0.12 :
	set(value):
		bright_ratio = value
		_build()

const Z_NEAR := 0.2
const Z_FAR := 1.4
const BLUE_DIM := Color("9fc4ff")
const BLUE_BRIGHT := Color("c2d8ff")
const RED_DIM := Color("ff9fa5")
const RED_BRIGHT := Color("ffc9cd")

# Key "base" not "size" — dot-access on a key named `size` resolves to Dictionary.size(), the method.
## per star: {f: Vector2 field coords, z: float, base: float, alpha: float, bright: bool}
var _stars : Array[Dictionary] = []


func _ready() -> void:
	_build()


## Seeds the field: uniform screen positions converted to field coords at random depths.
func _build() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = layout_seed
	_stars.clear()
	for i in star_count:
		var z : float = rng.randf_range(Z_NEAR + 0.1, Z_FAR)
		var screen := Vector2(rng.randf_range(0, 1920), rng.randf_range(0, 1080))
		_stars.append({
			"f": (screen - focus) * z,
			"z": z,
			"base": rng.randf_range(0.5, 1.2),
			"alpha": rng.randf_range(0.28, 0.5),
			"bright": rng.randf() < bright_ratio,
		})
	queue_redraw()


## Advances pan (in field space = parallax) and depth, wrapping both.
func _process(delta: float) -> void:
	if not animate or _stars.is_empty():
		return
	var step : float = delta * speed_scale
	for star in _stars:
		star.f += velocity * step
		star.z -= z_speed * step
		if star.z < Z_NEAR:
			star.z = Z_FAR
			star.f = _random_field(star.z)
		elif star.z > Z_FAR:
			star.z = Z_NEAR + 0.05
			star.f = _random_field(star.z)
		var screen : Vector2 = focus + star.f / star.z
		if screen.x < -30.0 or screen.x > 1950.0 or screen.y < -30.0 or screen.y > 1110.0:
			screen = Vector2(fposmod(screen.x + 30.0, 1980.0) - 30.0, fposmod(screen.y + 30.0, 1140.0) - 30.0)
			star.f = (screen - focus) * star.z
	queue_redraw()


## A fresh random field position for a respawned star at depth z.
func _random_field(z: float) -> Vector2:
	return (Vector2(randf_range(0, 1920), randf_range(0, 1080)) - focus) * z


## Glow disc under a core dot per star; size/alpha swell as depth closes.
func _draw() -> void:
	var dim : Color = RED_DIM if combat_tint else BLUE_DIM
	var bright : Color = RED_BRIGHT if combat_tint else BLUE_BRIGHT
	for star in _stars:
		var screen : Vector2 = focus + star.f / star.z
		# gentle depth growth (pow 0.7), capped — a z-dive swells stars, never balloons them
		var radius : float = minf(star.base * star_scale * pow(1.0 / star.z, 0.7), 3.5 * star_scale)
		var color : Color = bright if star.bright else dim
		color.a = clampf(star.alpha / star.z, 0.05, 0.85)
		# blur = stacked falloff rings (cheap gaussian): wide+faint through tight+soft, then the core
		var glow := color
		glow.a = color.a * 0.05
		draw_circle(screen, radius * 5.0, glow)
		glow.a = color.a * 0.09
		draw_circle(screen, radius * 3.2, glow)
		glow.a = color.a * 0.16
		draw_circle(screen, radius * 1.9, glow)
		draw_circle(screen, radius, color)
