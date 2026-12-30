shader_type canvas_item;
uniform vec4 replace1 : source_color;
uniform vec4 replace2 : source_color;

uniform vec4 color1 : source_color;
uniform vec4 color2 : source_color;

uniform float epsilon = 0.0001;

uniform vec4 flashColor : source_color;
uniform float flashAmmount : hint_range(0.0, 1.0, 0.1);

bool isSame(vec4 one, vec4 two) {
	return length(one - two) < epsilon;
}

void fragment() {
	if (!(COLOR.a <= 0.0)){
		if (isSame(COLOR, replace1)) {
			COLOR = color1;
		} else if (isSame(COLOR, replace2)) {
			COLOR = color2;
		} else {
			vec4 texture_color = texture(TEXTURE, UV);
			COLOR = mix(texture_color, flashColor, flashAmmount);
		}


	}


}

//void light() {
	// Called for every pixel for every light affecting the CanvasItem.
	// Uncomment to replace the default light processing function with this one.
//}
