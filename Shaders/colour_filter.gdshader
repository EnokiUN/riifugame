shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
const vec3[] allowed_colours = { vec3(0.597, 0.894, 0.312), vec3(1.0, 0.0, 0.0) };
instance uniform int allow_bitmap = 0;

void vertex() {
}

void fragment() {
	vec4 c = textureLod(screen_texture, SCREEN_UV, 0.0).rgba;
	for(int i = 0; i < 2; i++) {
		if(((allow_bitmap >> i) & 1) == 1 && distance(c.rgb, allowed_colours[i]) < .5) {
			
			COLOR = c;
		}
		else {
			float colourfullness = (c.r + c.g + c.b) / 3.0 * c.a;
			COLOR.rgb = vec3(colourfullness, colourfullness, colourfullness);
		}
	}
}