shader_type canvas_item;
render_mode blend_add;

// Silhouette glow: blurs the alpha of the badge's offscreen render (a SubViewport texture) and tints it —
// the glow hugs the letterforms/glyph outline instead of being a rectangular pad.

uniform vec4 glow_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float strength : hint_range(0.0, 2.0) = 0.8;
uniform float spread : hint_range(0.5, 4.0) = 1.5;

void fragment() {
	vec2 step_px = TEXTURE_PIXEL_SIZE * spread;
	float accum = 0.0;
	float total = 0.0;
	for (int x = -3; x <= 3; x++) {
		for (int y = -3; y <= 3; y++) {
			float weight = 1.0 / (1.0 + float(x * x + y * y));
			accum += texture(TEXTURE, UV + vec2(float(x), float(y)) * step_px).a * weight;
			total += weight;
		}
	}
	float glow_alpha = clamp(accum / total * strength, 0.0, 1.0);
	COLOR = vec4(glow_color.rgb, glow_alpha * glow_color.a);
}
