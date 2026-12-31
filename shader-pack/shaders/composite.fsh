#version 150

uniform sampler2D colortex0;
uniform float viewWidth;
uniform float viewHeight;
uniform float rainStrength;
uniform float frameTimeCounter;

in vec2 texcoord;
out vec4 fragColor;

const float BLOOM_STRENGTH = 0.12;
const float SATURATION = 1.08;

void main() {
    vec3 color = texture(colortex0, texcoord).rgb;

    vec3 luma = vec3(0.2126, 0.7152, 0.0722);
    float gray = dot(color, luma);
    color = mix(vec3(gray), color, SATURATION);

    // Soft highlight glow, using a small screen-space neighborhood.
    vec2 px = 1.0 / vec2(viewWidth, viewHeight);
    vec3 glow = vec3(0.0);
    for (int x = -2; x <= 2; x++) {
        for (int y = -2; y <= 2; y++) {
            vec3 sampleColor = texture(colortex0, texcoord + vec2(x, y) * px * 2.0).rgb;
            float brightness = max(max(sampleColor.r, sampleColor.g), sampleColor.b);
            glow += sampleColor * smoothstep(0.72, 1.35, brightness);
        }
    }
    glow /= 25.0;
    color += glow * BLOOM_STRENGTH;

    // Gentle cinematic contrast and restrained warm highlights.
    color = max(color, vec3(0.0));
    color = (color - 0.5) * 1.06 + 0.5;
    color *= vec3(1.025, 1.005, 0.98);
    color = color / (color + vec3(0.12));

    fragColor = vec4(color, 1.0);
}