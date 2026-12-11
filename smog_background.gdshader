shader_type canvas_item;

uniform vec2 speed1 = vec2(0.02, 0.005);
uniform vec2 speed2 = vec2(-0.012, 0.01);
uniform vec4 tint : source_color = vec4(0.45, 0.5, 0.42, 1.0);
uniform float brightness = 1.0;

void fragment() {
	float a = texture(TEXTURE, UV + speed1 * TIME).r;
	float b = texture(TEXTURE, UV * 1.6 + speed2 * TIME).r;
	float smog = (a + b) * 0.5;
	COLOR = vec4(tint.rgb * smog * brightness, 1.0);
}