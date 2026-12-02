uniform sampler2D pressure;
uniform sampler2D divergence;
uniform vec2 texelSize;
varying vec2 vUv;

float pressureAt(vec2 uv) {
  if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) return 0.0;
  return texture2D(pressure, uv).r;
}

void main() {
  float left = pressureAt(vUv - vec2(texelSize.x, 0.0));
  float right = pressureAt(vUv + vec2(texelSize.x, 0.0));
  float bottom = pressureAt(vUv - vec2(0.0, texelSize.y));
  float top = pressureAt(vUv + vec2(0.0, texelSize.y));
  float divergenceValue = texture2D(divergence, vUv).r;
  gl_FragColor = vec4((left + right + bottom + top - divergenceValue) * 0.25, 0.0, 0.0, 1.0);
}
