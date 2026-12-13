/* Picks a weight from corners based on the quadrant uv falls in.
 * corners.x, y, z, w map to top-left, bottom-left, top-right,
 * bottom-right. */
float weighted_corners(vec2 uv, vec4 corners) {
	vec2 split = clamp(ceil((uv - vec2(0.5)) * 2.0), 0.0, 1.0);
	vec2 side = mix(corners.xy, corners.zw, split.x);
	return mix(side.x, side.y, split.y);
}

float weighted_corners(vec2 uv) {
	return weighted_corners(uv, vec4(0.2, 0.1, 0.3, 0.5));
}
