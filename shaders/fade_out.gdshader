shader_type canvas_item;

uniform float fade_amount : hint_range(0.0, 1.0);

void fragment() {
    vec4 color = texture(TEXTURE, SCREEN_UV);
    color.a *= fade_amount;
    COLOR = color;
}