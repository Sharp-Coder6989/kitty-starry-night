#language slang 2026
// SPDX-License-Identifier: GPL-3.0-or-later
// Experiment 1: does a click start an animation we can see?
// A star appears where you click, flashes at once, and fades in 2.5 seconds.
import kitty_custom_shader_types;

static const float U = 2.0;   // size of one pixel of the star, in screen pixels

public float4
fragment_main(float4 color, KittyTextures t, KittyCustomShaderData d) {
    float2 vp = float2(d.viewport_size_pixels);
    float2 uv = d.mouse_pos.zw;                       // where the last left click was
    if (uv.x <= 0.0 || uv.y <= 0.0 || uv.x >= 1.0 || uv.y >= 1.0) return color;

    float p = t.animation_progress;                   // 0 at the click, up to 1 when it ends
    float flash = 1.0 - p;
    float2 a = abs(floor(t.pos * vp / U) - floor(uv * vp / U));
    float arm = 2.0 + 8.0 * flash;
    float v = 0.0;
    if (a.x == 0.0 && a.y == 0.0) v = 1.0;
    else if ((a.x == 0.0 || a.y == 0.0) && max(a.x, a.y) <= arm) v = 0.8 * (1.0 - max(a.x, a.y) / (arm + 1.0));
    v *= flash * 1.4;

    float3 star = float3(0.85, 0.90, 1.0) * v;
    return float4(color.rgb + star, max(color.a, saturate(v * 3.0)));
}
