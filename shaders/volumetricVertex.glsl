uniform float uTime;
uniform float uEntropy;

void main() {
    vec3 pos = position;

    // subtle breathing flow outward
    float noiseMotion = sin(pos.x*2.0 + uTime) * 0.1 * uEntropy;
    pos += normalize(pos) * noiseMotion;

    vec4 mvPosition = modelViewMatrix * vec4(pos,1.0);

    gl_PointSize = 2.0 + (uEntropy*4.0);
    gl_Position = projectionMatrix * mvPosition;
}