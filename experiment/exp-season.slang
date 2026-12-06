#language slang 2026
// SPDX-License-Identifier: GPL-3.0-or-later
// Experiment 2: can the pipeline (and so a script) set SEASON?
// A coloured strip is drawn at the top of the window. Its colour shows which
// SEASON number the shader received. SEASON 0 draws nothing.
import kitty_custom_shader_types;

static const int SEASON = 0;

static const float3 SEASON_COLOR[8] = {
    float3(0.0, 0.0, 0.0),   // 0 none
    float3(1.0, 0.1, 0.1),   // 1 Christmas: red
    float3(1.0, 0.8, 0.2),   // 2 New Year: gold
    float3(1.0, 0.4, 0.7),   // 3 Valentine: pink
    float3(0.2, 0.4, 1.0),   // 4 Tanabata: blue
    float3(1.0, 1.0, 0.4),   // 5 Tsukimi: yellow
    float3(1.0, 0.7, 0.8),   // 6 Sakura: light pink
    float3(1.0, 0.5, 0.0) }; // 7 Halloween: orange

public float4
fragment_main(float4 color, KittyTextures t, KittyCustomShaderData d) {
    float2 vp = float2(d.viewport_size_pixels);
    if (SEASON > 0 && SEASON < 8 && t.pos.y * vp.y > vp.y - 24.0) {
        return float4(SEASON_COLOR[SEASON] * 0.6, 1.0);
    }
    return color;
}
