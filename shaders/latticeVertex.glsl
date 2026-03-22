uniform float uTime;
uniform float uEntropy;
uniform float uMode;

void main() {
    vec3 pos = position;

    // subtle rotation/breath
    pos += normal * sin(uTime*2.0) * 0.01 * uEntropy;

    gl_Position = projectionMatrix * modelViewMatrix * vec4(pos, 1.0);
}