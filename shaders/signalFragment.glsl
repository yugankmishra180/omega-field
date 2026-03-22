uniform float uEntropy;

void main() {
    vec3 baseColor = vec3(0.08,0.1,0.14);
    vec3 glowColor = vec3(0.3,0.6,1.0);
    vec3 color = mix(baseColor, glowColor, uEntropy);

    gl_FragColor = vec4(color, 0.4 + uEntropy*0.4);
}