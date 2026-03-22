uniform float uEntropy;

void main() {
    float dist = length(gl_PointCoord - vec2(0.5));
    float alpha = smoothstep(0.5, 0.0, dist);

    vec3 baseColor = vec3(0.05,0.08,0.12);
    vec3 glowColor = vec3(0.2,0.4,0.8);
    vec3 color = mix(baseColor, glowColor, uEntropy);

    gl_FragColor = vec4(color, alpha * 0.6);
}