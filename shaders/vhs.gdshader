shader_type canvas_item;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;
uniform float interference_opacity : hint_range(0.0, 1.0) = 0.1; // Opacidade da interferência VHS
uniform float interference_speed = 5.0; // Velocidade da interferência
uniform float distortion_opacity : hint_range(0.0, 1.0) = 0.05; // Opacidade da distorção
uniform float distortion_speed = 1.0; // Velocidade da distorção

// Função para gerar ruído pseudo-aleatório
float random(vec2 uv) {
    return fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453123);
}

void fragment() {
    vec2 uv = SCREEN_UV;
    vec4 color = texture(SCREEN_TEXTURE, uv);

    // Aplicar interferência VHS
    if (interference_opacity > 0.0) {
        float n = random(uv * vec2(2.0, 200.0) + vec2(10.0, TIME * interference_speed)) * 0.1; // Intensidade do ruído ajustada para ser bem fraca
        color.rgb = mix(color.rgb, color.rgb + vec3(n), interference_opacity);
    }

    // Aplicar distorção horizontal
    if (distortion_opacity > 0.0) {
        float distortion = smoothstep(0.98, 1.0, sin(uv.y * 100.0 + (TIME * distortion_speed)));
        color.rgb = mix(color.rgb, color.rgb * vec3(1.2), distortion * distortion_opacity);
    }

    COLOR = color;
}
