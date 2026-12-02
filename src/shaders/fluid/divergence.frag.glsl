uniform sampler2D velocity;
uniform vec2 texelSize;
varying vec2 vUv;

void main() {
  float left = texture2D(velocity, vUv - vec2(texelSize.x, 0.0)).x;
  float right = texture2D(velocity, vUv + vec2(texelSize.x, 0.0)).x;
  float bottom = texture2D(velocity, vUv - vec2(0.0, texelSize.y)).y;
  float top = texture2D(velocity, vUv + vec2(0.0, texelSize.y)).y;
  float divergence = 0.5 * (right - left + top - bottom);
  gl_FragColor = vec4(divergence, 0.0, 0.0, 1.0);
}
