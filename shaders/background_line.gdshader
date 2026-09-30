shader_type canvas_item;

uniform float speed = 1.0;
uniform float alpha = 0.9;

varying vec4 vertex_color;

void vertex() {
	vertex_color = COLOR;
}

void fragment() {
	vec2 newUV = vec2(UV.x + (TIME * speed), UV.y);
	vec4 preColor = texture(TEXTURE, newUV);
	if (preColor.a > 0.0) {
		preColor.a = alpha;
	}
	COLOR = preColor;
	COLOR.a = vertex_color.a*preColor.a;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
