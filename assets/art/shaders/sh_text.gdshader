shader_type canvas_item;
render_mode unshaded;

uniform sampler2D noise_tex : repeat_enable;
uniform float wiggle_intensity = .5;
uniform sampler2D fade_tex : repeat_enable;

varying vec4 vertex_color;
varying vec2 pixel_size_inverse;

void vertex() {
	vertex_color = COLOR;
	pixel_size_inverse = TEXTURE_PIXEL_SIZE;
}

void fragment() {
	float time = floor(TIME * 3.0) * .178;
	vec2 noise = texture(noise_tex, UV * 3.0 + vec2(time, time * 1.3)).rg;
	vec2 uv = UV + (noise - vec2(.5, .5)) * 10.0 * wiggle_intensity * pixel_size_inverse;
	vec4 text = texture(TEXTURE, uv);
	COLOR.rgb = text.rgb * vertex_color.rgb; // essentail for text color (sad haha)
	
	vec2 screen_uv = SCREEN_UV * vec2(8.0, 4.5);
	float fade = (2.0 + (abs(SCREEN_UV - vec2(.5, .5)).r + abs(SCREEN_UV - vec2(.5, .5)).g) * 2.0 - texture(fade_tex, screen_uv).r) * .25;
	COLOR.a = text.a * step(fade, vertex_color.a);
}
