uniform float uEntropy;
uniform float uTime;
varying vec2 vUv;

void main() {
    float glow = 0.15 + (uEntropy * 0.6);
    float pulse = sin(uTime * 1.5) * 0.05 * uEntropy;

    vec3 baseColor = vec3(0.05,0.08,0.12);
    vec3 glowColor = vec3(0.2,0.4,0.8);

    vec3 color = mix(baseColor, glowColor, glow + pulse);
    gl_FragColor = vec4(color,1.0);
}