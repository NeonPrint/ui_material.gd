
/* Flips the coordinates horizontally. Flipping is relative to the input
 * coordinates, not the container, so content mirrors around itself.
 * Matches the Mirror X output of Flip. */
vec2 uv_mirror_x(vec2 uv) {
	return vec2(1.0 - uv.x, uv.y);
}

/* Flips the coordinates vertically. Matches the Mirror Y output of
 * Flip. */
vec2 uv_mirror_y(vec2 uv) {
	return vec2(uv.x, 1.0 - uv.y);
}

/* Flips both coordinates at once. Matches the Mirror X and Y output of
 * Flip. */
vec2 uv_mirror_xy(vec2 uv) {
	return vec2(1.0) - uv;
}

/* Scales the coordinate space around scale_center. Scaling is relative
 * to the input coordinates, so content translated elsewhere keeps
 * scaling around its own position. Values near zero clamp to 0.001 to
 * avoid division blowups. Matches Scale. */
vec2 uv_scale(vec2 uv, vec2 scale_center, vec2 scale) {
	vec2 safe_scale = max(scale, vec2(0.001));
	return (uv - scale_center) / safe_scale + scale_center;
}

vec2 uv_scale(vec2 uv) {
	return uv_scale(uv, vec2(0.5), vec2(0.5));
}

/* Rotates the coordinate space around rotation_center. rotation_angle is
 * expressed in full turns where 0..1 maps to 0..TAU. */
vec2 uv_rotate(vec2 uv, vec2 rotation_center, float rotation_angle) {
	vec2 centered_uv = uv - rotation_center;
	float angle = rotation_angle * TAU;
	float sine = sin(angle);
	float cosine = cos(angle);
	vec2 rotated_uv = vec2(
			dot(centered_uv, vec2(cosine, -sine)),
			dot(centered_uv, vec2(sine, cosine)));
	return rotation_center + rotated_uv;
}

vec2 uv_rotate(vec2 uv, float rotation_angle) {
	return uv_rotate(uv, vec2(0.5), rotation_angle);
}

vec2 uv_rotate(vec2 uv) {
	return uv_rotate(uv, vec2(0.5), 0.0);
}

/* Translates the coordinate space without clamping the range. The
 * horizontal axis is inverted so positive translate.x moves right,
 * matching Translate's user-facing convention. */
vec2 uv_translate_raw(vec2 uv, vec2 translate) {
	return uv + vec2(-translate.x, translate.y);
}

vec2 uv_translate_raw(vec2 uv) {
	return uv_translate_raw(uv, vec2(0.0));
}

/* Same translation as uv_translate_raw, wrapped back into 0..1 with
 * fract so content tiles. Matches the UVs repeat output of Translate. */
vec2 uv_translate_repeat(vec2 uv, vec2 translate) {
	return fract(uv_translate_raw(uv, translate));
}

vec2 uv_translate_repeat(vec2 uv) {
	return uv_translate_repeat(uv, vec2(0.0));
}

struct symmetry_result {
	vec2 symmetric_uv;
	float right_side_mask;
	float left_side_mask;
};

/* Mirrors the coordinates across the chosen axis, rotates and scales the
 * result, then returns all outputs of Symmetry. symmetry_axis floors to 0
 * or 1: 0 mirrors horizontally across the vertical axis, 1 vertically
 * across the horizontal axis. flip_other_axis_too mirrors the other
 * coordinate as well. The side masks describe the mirror split before
 * rotation and scale. */
symmetry_result uv_symmetry(
		vec2 uv,
		float symmetry_axis,
		vec2 offset,
		bool flip_other_axis_too,
		float rotation,
		vec2 scale) {
	float axis = floor(symmetry_axis);
	vec2 tiling = mix(vec2(1.0, 2.0), vec2(2.0, 1.0), axis);
	vec2 scaled_uv = uv * tiling;
	vec2 base_uv = fract(scaled_uv) + offset;
	vec2 mirrored_uv = vec2(1.0) - base_uv + 2.0 * offset;
	vec2 flip_x = vec2(mirrored_uv.x, base_uv.y);
	vec2 flip_y = vec2(base_uv.x, mirrored_uv.y);
	vec2 axis_zero = flip_other_axis_too ? flip_y : flip_x;
	vec2 axis_one = flip_other_axis_too ? flip_x : flip_y;

	float right_side_mask = clamp(
			floor(mix(scaled_uv.y, scaled_uv.x, axis)),
			0.0,
			1.0);

	vec2 symmetric_uv = mix(
			base_uv,
			mix(axis_zero, axis_one, axis),
			right_side_mask);

	symmetry_result result;
	result.symmetric_uv = symmetric_uv;
	result.right_side_mask = right_side_mask;
	result.left_side_mask = 1.0 - right_side_mask;

	vec2 rotated_uv = uv_rotate(result.symmetric_uv, vec2(0.5), rotation);

	result.symmetric_uv = uv_scale(rotated_uv, vec2(0.5), scale);

	return result;
}

symmetry_result uv_symmetry(vec2 uv) {
	return uv_symmetry(uv, 1.0, vec2(0.0), true, 0.0, vec2(1.0));
}
