shader_type spatial;
render_mode unshaded, depth_draw_never;

uniform float pixelation : hint_range(0.001, 0.1) = 0.01;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_linear;

void fragment() {
    vec2 pixel_uv = floor(SCREEN_UV / pixelation) * pixelation;
    ALBEDO = texture(screen_texture, pixel_uv).rgb;
}