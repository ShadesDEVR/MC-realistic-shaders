# Hyper Realistic Shaders

A Minecraft Java visual project with two separate installable components:

- `resource-pack/` — resource-pack metadata, branding, and texture assets.
- `shader-pack/` — an Iris shader-pack starter with improved water appearance, lighting, reflections, fog, and color grading.

## Install

1. Download the repository as a ZIP.
2. Put the resource-pack folder in `.minecraft/resourcepacks`.
3. Put the shader-pack folder in `.minecraft/shaderpacks`.
4. Enable the resource pack in Minecraft and the shader pack in Iris.

**Important:** Minecraft resource packs and shader packs are different formats. Resource packs provide textures/models; shader packs change rendering. This repository keeps both together but they must be enabled separately.

## Current status

This is the first playable foundation, not a path-traced renderer. Water and lighting effects depend on Iris and the GPU. Some advanced effects are intentionally conservative for compatibility. The target Minecraft version is 26.4.1; verify the resource-pack format against that exact client before publishing a release.
