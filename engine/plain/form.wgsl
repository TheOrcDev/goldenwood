// Before the light: only depth and normals, for package lens. Behind frame.wgsl, wind.wgsl and lens' NORMAL_WGSL. After a change:
// node kit/plain/make-shader.mjs

struct Point {
  // the same to the bit as in thing.wgsl, which draws only where its depth is the one from here
  @invariant @builtin(position) at: vec4f,
  @location(0) normal: vec3f,
}

@vertex fn vs(@location(0) corner: vec3f, @location(1) normal: vec3f, @location(2) uv: vec2f, @location(5) x: vec4f, @location(6) y: vec4f, @location(7) z: vec4f, @location(9) surface: vec4f) -> Point {
  let c = vec4f(corner, 1.0);
  let still = vec3f(dot(x, c), dot(y, c), dot(z, c));
  let foot = vec3f(x.w, y.w, z.w);
  let wind = swayed(corner, foot, still.y - foot.y, uv.y, sway_of(surface.w));
  let place = still + wind.xyz;
  let a = vec3f(x.x, y.x, z.x);
  let b = vec3f(x.y, y.y, z.y);
  let d = vec3f(x.z, y.z, z.z);
  var out: Point;
  out.at = frame.matrix * vec4f(place, 1.0);
  out.normal = a * (normal.x / dot(a, a)) + b * (normal.y / dot(b, b)) + d * (normal.z / dot(d, d)) + vec3f(0.45, 0.0, 0.3) * wind.w;
  return out;
}

@fragment fn fs(p: Point) -> @location(0) vec4f { return vec4f(0.0, 0.0, pack_normal(normalize(p.normal))); }
