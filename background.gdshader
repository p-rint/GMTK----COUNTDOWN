shader_type canvas_item;


uniform sampler2D noise1 : source_color, repeat_enable;
uniform sampler2D noise2 : source_color, repeat_enable;
uniform sampler2D noise3 : source_color, repeat_enable;

uniform float brightness : hint_range(0.0, .3, 0.01);
uniform float brightness2 : hint_range(0.4, 1.0, 0.1);

uniform sampler2D color : source_color;
void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 n1 = texture(noise1, UV + sin(TIME/2.0) * vec2(.2,.3));
	vec4 n2 = texture(noise2, UV + TIME/4.0 * vec2(.03,0.0));
	vec4 n3 = texture(noise2, UV + TIME * vec2(-.08,0.0));
	
	float bright = (n1 + n2 + n3).r/3.0 + brightness;
	
	vec4 col = texture(color, vec2(bright));
	COLOR = col + UV.y* brightness2;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
