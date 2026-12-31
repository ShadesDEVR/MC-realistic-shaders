#version 150

uniform sampler2D texture;
uniform float frameTimeCounter;
uniform float rainStrength;
uniform vec3 skyColor;
uniform float viewWidth;
uniform float viewHeight;

in vec2 texcoord;
in vec4 glcolor;
in vec3 viewPos;
in vec3 normal;

out vec4 fragColor;

const float PI = 3.14159265;
#define WATER_STYLE 2
#define REFLECTION_STRENGTH 0.85

void main() {
    vec4 tex = texture2D(texture, texcoord) * glcolor;
    vec3 n = normalize(normal);
    vec3 viewDir = normalize(-viewPos);

    float fresnel = pow(1.0 - clamp(dot(n, viewDir), 0.0, 1.0), 4.0);
    float waveA = sin((texcoord.x * 34.0 + frameTimeCounter * 0.75) * 2.0 * PI);
    float waveB = cos((texcoord.y * 27.0 - frameTimeCounter * 0.55) * 2.0 * PI);
    float ripples = 0.5 + 0.5 * waveA * waveB;

    vec3 deepWater = vec3(0.012, 0.105, 0.16);
    vec3 shallowWater = vec3(0.055, 0.34, 0.39);
    vec3 waterTint = mix(deepWater, shallowWater, clamp(tex.r * 0.55 + ripples * 0.25, 0.0, 1.0));
    waterTint = mix(waterTint, vec3(0.22, 0.48, 0.54), rainStrength * 0.35);

    float sparkle = pow(max(0.0, dot(reflect(-viewDir, n), normalize(vec3(-0.35, 0.8, 0.45)))), 48.0);
    vec3 color = mix(tex.rgb, waterTint, 0.58);
    color += vec3(0.22, 0.48, 0.58) * fresnel * REFLECTION_STRENGTH * 0.38;
#if WATER_STYLE == 0
    color = mix(tex.rgb, color, 0.45);
#elif WATER_STYLE == 1
    color = mix(tex.rgb, color, 0.78);
#endif
    color += vec3(0.65, 0.82, 0.9) * sparkle * 0.12;
    fragColor = vec4(color, tex.a);
}