#language slang 2026
// SPDX-License-Identifier: GPL-3.0-or-later
// The click star of kitty-starry-night, as its own shader.
// Use it through starry-night.pipeline: it runs only after a left click, flashes
// at the spot you clicked and fades out in a moment. Like the main shader it
// only draws on pixels that show the plain background, so text is never touched.
import kitty_custom_shader_types;

// Keep these the same as in starry-night.slang.
static const float BRIGHTNESS = 0.70;
static const int PALETTE = 0;
static const float ALT_SCREEN_DIM = 0.35;
static const float PIXEL_SCALE = 2.0;

static const float3 STAR_PALETTE[5] = {
    float3(0.85, 0.90, 1.00), float3(0.55, 0.65, 1.00), float3(1.00, 0.90, 0.70),
    float3(0.60, 1.00, 0.70), float3(0.80, 0.70, 1.00) };

// START_FUNCTION_SIGNATURE
public float4
fragment_main(float4 color, KittyTextures t, KittyCustomShaderData d) {
    // END_FUNCTION_SIGNATURE
    float3 d1 = abs(color.rgb - d.background.rgb);
    float3 d2 = abs(color.rgb - d.active_window_background.rgb);
    float diff = min(max(d1.r, max(d1.g, d1.b)), max(d2.r, max(d2.g, d2.b)));
    float mask = 1.0 - smoothstep(0.004, 0.03, diff);
    if (mask <= 0.0) return color;

    float2 vp = float2(d.viewport_size_pixels);
    float2 uv = d.mouse_pos.zw;   // where the last left click was
    if (uv.x <= 0.0 || uv.y <= 0.0 || uv.x >= 1.0 || uv.y >= 1.0) return color;

    float U = PIXEL_SCALE > 0.0 ? PIXEL_SCALE : max(2.0, floor(vp.y / 400.0));
    float flash = 1.0 - t.animation_progress;   // 1 at the click, 0 when it is over
    float2 a = abs(floor(t.pos * vp / U) - floor(uv * vp / U));
    float arm = 2.0 + 8.0 * flash;
    float v = 0.0;
    if (a.x == 0.0 && a.y == 0.0) v = 1.0;
    else if ((a.x == 0.0 || a.y == 0.0) && max(a.x, a.y) <= arm) v = 0.8 * (1.0 - max(a.x, a.y) / (arm + 1.0));
    else if (a.x == 1.0 && a.y == 1.0) v = 0.35 * flash;
    v *= flash * 1.4;

    float dim = lerp(1.0, ALT_SCREEN_DIM, d.active_window_alternate_screen);
    float3 add = STAR_PALETTE[PALETTE] * (v * BRIGHTNESS * mask * dim);
    float alpha = max(color.a, saturate(max(add.r, max(add.g, add.b)) * 3.0));
    return float4(color.rgb + add, alpha);
}
