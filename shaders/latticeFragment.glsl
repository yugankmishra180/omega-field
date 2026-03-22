uniform float uEntropy;
uniform float uMode;

void main() {
    vec3 baseColor = vec3(0.05,0.08,0.12);
    vec3 glowColor = vec3(0.3,0.6,1.0);
    float alpha = 0.2 + uEntropy * 0.5;
    vec3 color = mix(baseColor, glowColor, uEntropy);
    gl_FragColor = vec4(color, alpha);
}