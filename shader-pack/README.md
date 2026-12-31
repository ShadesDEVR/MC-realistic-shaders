# Hyper Realistic Shaders — Iris

Place this folder in `.minecraft/shaderpacks/` and select it in Iris.

## Visual goals
- Rich blue-green water tint and view-angle Fresnel highlights.
- Animated ripple modulation and subtle specular sparkle.
- Cinematic saturation, contrast, and soft highlight glow.
- Low / Medium / High profiles in `shaders.properties`.

## Compatibility note
This is an experimental Iris GLSL starter. Iris shader interfaces can change, and the water pass may need matching vertex outputs for the exact Iris version. Test with Iris on Minecraft 26.4.1; if the shader reports a compile error, use the Iris log to identify the changed interface. The shader pack is not equivalent to a full path-traced renderer and does not yet provide physically accurate screen-space reflections, refraction, shadows, or volumetric lighting.
