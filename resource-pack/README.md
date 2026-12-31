# Hyper Realistic Resource Pack

Target: Minecraft Java 26.4.1 (resource-pack format 104).

This folder is the texture-pack half of the project. It is intentionally separate from the shader pack: texture packs cannot implement real-time water reflections or dynamic lighting by themselves. Those effects live in the Iris shader pack.

Add original PNG textures under `assets/minecraft/textures/`. Keep vanilla-style pixel dimensions and test each texture in-game. The first commit establishes a valid pack manifest and branding; it does not yet replace every vanilla texture.
