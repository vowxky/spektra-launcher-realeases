uniform sampler2D velocity;
uniform sampler2D smoke;
uniform sampler2D source;
uniform vec2 scale;
uniform vec2 smokeTexel;
uniform vec2 drift;
uniform float delta;
varying vec2 vUv;

void main() {
  vec2 local = texture2D(velocity, vUv).rg;
  vec2 midpoint = vUv - 0.5 * delta * local / scale;
  vec2 origin = vUv - delta * (texture2D(velocity, midpoint).rg / scale + drift);
  float density = texture2D(smoke, origin).a;
  float ambient = texture2D(source, vUv).a;

  float spread = smoothstep(0.04, 1.2, length(local));
  if (spread > 0.001) {
    vec2 radius = smokeTexel * (1.0 + 4.0 * spread);
    float blurred = 0.25 * (
      texture2D(smoke, origin + vec2(radius.x, 0.0)).a +
      texture2D(smoke, origin - vec2(radius.x, 0.0)).a +
      texture2D(smoke, origin + vec2(0.0, radius.y)).a +
      texture2D(smoke, origin - vec2(0.0, radius.y)).a
    );
    density = mix(density, blurred, spread * 0.6);
    density *= 1.0 - spread * delta * 0.9;
  }

  if (origin.x < 0.0 || origin.x > 1.0 || origin.y < 0.0 || origin.y > 1.0) density = ambient;
  density = mix(density, ambient, 1.0 - exp(-delta * 0.12));
  gl_FragColor = vec4(0.61, 0.65, 0.72, density);
}
