uniform float uTime;
uniform float uEntropy;
uniform float uMode;
varying vec2 vUv;

void main() {
    vUv = uv;
    vec3 pos = position;

    // subtle breathing based on entropy
    float wave = sin(pos.y * 4.0 + uTime) * 0.02 * uEntropy;
    pos += normal * wave;

    // DOMINANT minor warp
    if(uMode > 2.5){
        pos += normal * sin(uTime * 2.0) * 0.01;
    }

    gl_Position = projectionMatrix * modelViewMatrix * vec4(pos, 1.0);
}