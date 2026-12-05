// niri: active-gradient from="#ffb38a" to="#ff6f91" angle=45
// Same direction as CSS linear-gradient(45deg): bottom-left to top-right.
vec4 border(vec2 uv) {
  vec3 from = vec3(1.000, 0.702, 0.541); // #ffb38a
  vec3 to = vec3(1.000, 0.435, 0.569);   // #ff6f91
  vec2 dir = vec2(0.70710678, -0.70710678);
  vec2 p = (uv - 0.5) * umbriel_size;
  float len = dot(umbriel_size, abs(dir));
  float t = clamp(dot(p, dir) / len + 0.5, 0.0, 1.0);
  float a = umbriel_sample(uv).a; // coverage of the native ring
  return vec4(mix(from, to, t) * a, a);
}
