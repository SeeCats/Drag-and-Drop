extends Node

const RED = Color(Color.RED)

const GREEN = Color(Color.GREEN)
const BLUE = Color(Color.BLUE)
const WHITE = Color(Color.GHOST_WHITE)
const ELECTRIC_LIME : Color = Color("B0FF00")

const ELEMENT_COLOR = [RED, GREEN, BLUE, WHITE]
# Indexed by Element {RED,GREEN,BLUE,WHITE}.
# WHITE (3) is a reserved-dormant element: a ghost-white placeholder so element-indexed lookups never go OOB.
const NEON_COLOR = [
	Color.MAGENTA,
	ELECTRIC_LIME,
	Color.CYAN,
	WHITE,
]
const HALF = [
	Color(1,0,1,0.05),
	Color(0.2,1,0.2,0.05),
	Color(0,1,1,0.05),
	Color(1,1,1,0.05),
]

# Magenta reads hotter than the others at equal saturation (non-spectral hue), so it tames harder.
## Per-neon taming amount toward white for font use, indexed like NEON_COLOR.
const TEXT_TONE_AMOUNT = [0.95, 0.85, 0.85, 0.85]


## Neon by index, tamed for font use: full neon vibrates as text.
static func text_neon(index: int) -> Color:
	return NEON_COLOR[index].lerp(WHITE, TEXT_TONE_AMOUNT[index])


## Tamed variant of an arbitrary color for font use.
static func text_tone(color: Color) -> Color:
	return color.lerp(WHITE, 0.85)


## Dimmed variant for furniture borders (slot frames, chips): keeps the hue, drops the shout.
static func frame_tone(color: Color) -> Color:
	return color.darkened(0.5)


# Halos light a broad area, so the text amounts overshoot to white there — halos keep more hue.
# Currently UNUSED: since the white-foreground ruling, token glows run full neon; kept in case colored glyphs return.
## Per-neon taming toward white for halo/aura tinting, indexed like NEON_COLOR.
const HALO_TONE_AMOUNT = [0.85, 0.65, 0.65, 0.65]


## Neon by index, tamed for halo/aura use.
static func halo_neon(index: int) -> Color:
	return NEON_COLOR[index].lerp(WHITE, HALO_TONE_AMOUNT[index])


static func from_name(key: String) -> Color:
	match key:
		"red":        return RED
		"green":      return GREEN
		"blue":       return BLUE
		"white":      return WHITE
		"neon_red":   return NEON_COLOR[0]
		"neon_green": return NEON_COLOR[1]
		"neon_blue":  return NEON_COLOR[2]
		"neon_white": return NEON_COLOR[3]
		_:            return Color(key)  # fallback: treat as hex
