/* Pseudo-random value from a single float, matching the Single Value
 * output of Random. Same input always yields the same output. */
float single_value(float value) {
	return fract(sin(value * TAU)) * 2.0 - 1.0;
}

struct random_result {
	float d1;
	vec2 d2;
};

/* Grayscale and 2D pseudo-random noise from a vector2 input, matching
 * the 1D and 2D outputs of Random. seed differentiates noises that
 * would otherwise look alike. */
random_result random(vec2 value, float seed) {
	float combined_seed = seed + 43758.546875;

	vec2 const_x = vec2(351.635010, 649.856018);
	vec2 const_y = vec2(574.986755, 284.381744);

	float dot_x = dot(value, const_x) * TAU;
	float dot_y = dot(value, const_y) * TAU;

	float rand_x = fract(sin(dot_x) * combined_seed) * 2.0 - 1.0;
	float rand_y = fract(sin(dot_y) * combined_seed) * 2.0 - 1.0;

	vec2 abs_result = abs(vec2(rand_x, rand_y));

	random_result result;
	result.d1 = abs_result.x;
	result.d2 = abs_result;

	return result;
}

/* Per-cell random values: quantizes the UVs to a 10x10 grid before
 * hashing, so every cell of the grid shares one random value. */
random_result random_uvs(vec2 uv, float seed) {
	return random(ceil(uv * 10.0), seed);
}
