uniform float uTime;
uniform float uEntropy;

void main() {
    vec3 pos = position;

    // subtle oscillation along vector
    float flow = sin(uTime + pos.x*3.0) * 0.05 * uEntropy;
    pos += normalize(pos) * flow;

    gl_Position = projectionMatrix * modelViewMatrix * vec4(pos,1.0);
}