struct sdf_operation_result {
	float exact;
	float smoothed;
};

/**
 * Boolean union. exact is min(a, b) and keeps hard edges.
 */
sdf_operation_result sdf_union(
		float a,
		float b,
		float blend_amount) {
	sdf_operation_result result;

	result.exact = min(a, b);

	float h = clamp(0.5 + 0.5 * (b - a) / blend_amount, 0.0, 1.0);
	result.smoothed = mix(b, a, h) - blend_amount * h * (1.0 - h);

	return result;
}

/* 
 * Boolean subtraction. exact is max(a, -b) and keeps hard edges.
 * Changing the order of the inputs changes the outcome.
 */
sdf_operation_result sdf_subtraction(
		float a,
		float b,
		float blend_amount) {
	sdf_operation_result result;

	result.exact = max(a, -b);

	float h = clamp(0.5 - 0.5 * (a + b) / blend_amount, 0.0, 1.0);
	result.smoothed = mix(a, -b, h) + blend_amount * h * (1.0 - h);

	return result;
}

/* 
 * Boolean intersection. exact is max(a, b) and keeps hard edges.
 */
sdf_operation_result sdf_intersection(
		float a,
		float b,
		float blend_amount) {
	sdf_operation_result result;

	result.exact = max(a, b);

	float h = clamp(0.5 - 0.5 * (b - a) / blend_amount, 0.0, 1.0);
	result.smoothed = mix(b, a, h) + blend_amount * h * (1.0 - h);

	return result;
}


sdf_operation_result sdf_union(float a, float b) {
	return sdf_union(a, b, 0.2);
}

sdf_operation_result sdf_subtraction(float a, float b) {
	return sdf_subtraction(a, b, 0.2);
}

sdf_operation_result sdf_intersection(float a, float b) {
	return sdf_intersection(a, b, 0.2);
}
