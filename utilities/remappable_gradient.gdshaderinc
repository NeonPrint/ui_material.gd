/* Linear weight of mask between pos_a and pos_b. */
float _get_grad_alpha(float pos_a, float pos_b, float mask) {
	return clamp((mask - pos_a) / (pos_b - pos_a), 0.0, 1.0);
}

/* Maps up to three colors onto a grayscale input like a gradient map,
 * stop positions controlled by p1..p3. Any gradient or grayscale
 * texture works as mask. Matches the Gradient 3 Colors output of
 * Remappable Gradient - color. */
vec3 gradient_3(
		float mask,
		vec3 c1,
		vec3 c2,
		vec3 c3,
		float p1,
		float p2,
		float p3) {
	vec3 color = mix(c1, c2, _get_grad_alpha(p1, p2, mask));
	color = mix(color, c3, _get_grad_alpha(p2, p3, mask));
	return color;
}

/* Default positions 0.0, 0.25, 0.45. */
vec3 gradient_3(float mask, vec3 c1, vec3 c2, vec3 c3) {
	return gradient_3(mask, c1, c2, c3, 0.0, 0.25, 0.45);
}

/* Preset colors red, green, purple. */
vec3 gradient_3(float mask) {
	vec3 c1 = vec3(1.0, 0.036, 0.036);
	vec3 c2 = vec3(0.181, 0.776, 0.145);
	vec3 c3 = vec3(0.736, 0.115, 0.921);

	return gradient_3(mask, c1, c2, c3);
}

/* Four-color variant of gradient_3. */
vec3 gradient_4(
		float mask,
		vec3 c1,
		vec3 c2,
		vec3 c3,
		vec3 c4,
		float p1,
		float p2,
		float p3,
		float p4) {
	vec3 color = gradient_3(mask, c1, c2, c3, p1, p2, p3);
	return mix(color, c4, _get_grad_alpha(p3, p4, mask));
}

/* Default positions 0.0, 0.25, 0.45, 0.65. */
vec3 gradient_4(float mask, vec3 c1, vec3 c2, vec3 c3, vec3 c4) {
	return gradient_4(mask, c1, c2, c3, c4, 0.0, 0.25, 0.45, 0.65);
}

/* Preset colors red, green, purple, yellow. */
vec3 gradient_4(float mask) {
	vec3 c1 = vec3(1.0, 0.036, 0.036);
	vec3 c2 = vec3(0.181, 0.776, 0.145);
	vec3 c3 = vec3(0.736, 0.115, 0.921);
	vec3 c4 = vec3(0.932, 0.658, 0.082);

	return gradient_4(mask, c1, c2, c3, c4);
}

/* Five-color variant of gradient_3. */
vec3 gradient_5(
		float mask,
		vec3 c1,
		vec3 c2,
		vec3 c3,
		vec3 c4,
		vec3 c5,
		float p1,
		float p2,
		float p3,
		float p4,
		float p5) {
	vec3 color = gradient_4(mask, c1, c2, c3, c4, p1, p2, p3, p4);
	return mix(color, c5, _get_grad_alpha(p4, p5, mask));
}

/* Default positions 0.0, 0.25, 0.45, 0.65, 1.0. */
vec3 gradient_5(float mask, vec3 c1, vec3 c2, vec3 c3, vec3 c4, vec3 c5) {
	return gradient_5(mask, c1, c2, c3, c4, c5, 0.0, 0.25, 0.45, 0.65, 1.0);
}

/* Preset colors red, green, purple, yellow, blue. */
vec3 gradient_5(float mask) {
	vec3 c1 = vec3(1.0, 0.036, 0.036);
	vec3 c2 = vec3(0.181, 0.776, 0.145);
	vec3 c3 = vec3(0.736, 0.115, 0.921);
	vec3 c4 = vec3(0.932, 0.658, 0.082);
	vec3 c5 = vec3(0.054, 0.129, 0.953);

	return gradient_5(mask, c1, c2, c3, c4, c5);
}

/* Grayscale version of gradient_3, matching Remappable Gradient -
 * float. Feeding Linear Time lets a drawn gradient drive animation
 * timing without curves. */
float gradient_3_float(
		float mask,
		float v1,
		float v2,
		float v3,
		float p1,
		float p2,
		float p3) {
	return gradient_3(mask, vec3(v1), vec3(v2), vec3(v3), p1, p2, p3).r;
}

/* Default positions match gradient_3. */
float gradient_3_float(float mask, float v1, float v2, float v3) {
	return gradient_3(mask, vec3(v1), vec3(v2), vec3(v3)).r;
}

/* Preset values 1.0, 0.0, 0.2. */
float gradient_3_float(float mask) {
	float v1 = 1.0;
	float v2 = 0.0;
	float v3 = 0.2;

	return gradient_3_float(mask, v1, v2, v3);
}

/* Four-value variant of gradient_3_float. */
float gradient_4_float(
		float mask,
		float v1,
		float v2,
		float v3,
		float v4,
		float p1,
		float p2,
		float p3,
		float p4) {
	return gradient_4(mask, vec3(v1), vec3(v2), vec3(v3), vec3(v4), p1, p2, p3, p4).r;
}

/* Default positions match gradient_4. */
float gradient_4_float(float mask, float v1, float v2, float v3, float v4) {
	return gradient_4(mask, vec3(v1), vec3(v2), vec3(v3), vec3(v4)).r;
}

/* Preset values 0.0, 1.0, 0.2, 0.8. */
float gradient_4_float(float mask) {
	float v1 = 0.0;
	float v2 = 1.0;
	float v3 = 0.2;
	float v4 = 0.8;

	return gradient_4_float(mask, v1, v2, v3, v4);
}

/* Five-value variant of gradient_3_float. */
float gradient_5_float(
		float mask,
		float v1,
		float v2,
		float v3,
		float v4,
		float v5,
		float p1,
		float p2,
		float p3,
		float p4,
		float p5) {
	return gradient_5(mask, vec3(v1), vec3(v2), vec3(v3),
			vec3(v4), vec3(v5), p1, p2, p3, p4, p5)
			.r;
}

/* Default positions match gradient_5. */
float gradient_5_float(float mask, float v1, float v2, float v3, float v4, float v5) {
	return gradient_5(mask, vec3(v1), vec3(v2), vec3(v3), vec3(v4), vec3(v5)).r;
}

/* Preset values 0.0, 1.0, 0.2, 0.8, 0.1. */
float gradient_5_float(float mask) {
	float v1 = 0.0;
	float v2 = 1.0;
	float v3 = 0.2;
	float v4 = 0.8;
	float v5 = 0.1;

	return gradient_5_float(mask, v1, v2, v3, v4, v5);
}
