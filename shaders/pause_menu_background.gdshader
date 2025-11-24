shader_type canvas_item;

uniform vec4 color_left : source_color = vec4(0.0, 0.0, 0.0, 0.8);
uniform vec4 color_right : source_color = vec4(0.0, 0.0, 0.0, 0.0);

void fragment() {
    float t = UV.x;
    COLOR = mix(color_left, color_right, t);
}
