shader_type spatial;
render_mode depth_draw_opaque, cull_back, diffuse_burley, specular_schlick_ggx;

uniform float dissolve_amount : hint_range(0.0, 1.0) = 1.0;
uniform vec3 shadow_tint : source_color = vec3(0.025, 0.035, 0.055);
uniform float edge_glow : hint_range(0.0, 1.0) = 0.18;

varying vec3 local_position;

void vertex() {
	local_position = VERTEX;
}

void fragment() {
	vec2 cell = floor(UV * vec2(42.0, 18.0));
	float noise_value = fract(sin(dot(cell, vec2(12.9898, 78.233))) * 43758.5453);
	float threshold = dissolve_amount;
	if (noise_value < threshold) {
		discard;
	}

	float edge = 1.0 - smoothstep(0.0, 0.12, abs(noise_value - threshold));
	ALBEDO = shadow_tint;
	ROUGHNESS = 1.0;
	EMISSION = shadow_tint * (0.35 + edge * edge_glow * 3.0);
}