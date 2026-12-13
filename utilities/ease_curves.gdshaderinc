// Easing curves converted from the UE material functions.

// Ease-in with a sine curve: slow start, fast end. Matches the Ease In Sine output of Ease Curves.
float ease_in_sine(float value) {
	return 1.0 - cos(value * TAU * 0.25);
}

// Ease-out with a sine curve: fast start, slow end. Matches the Ease Out Sine output of Ease Curves.
float ease_out_sine(float value) {
	return sin(value * TAU * 0.25);
}

// Ease-in and out with a sine curve. Matches the Ease In Out Sine output of Ease Curves.
float ease_in_out_sine(float value) {
	return (1.0 - cos(value * TAU * 0.5)) * 0.5;
}

// Ease-in on a cubic curve (power of 3). Matches the Ease In Cubic output of Ease Curves.
float ease_in_cubic(float value) {
	return value * value * value;
}

/* Ease-out on a cubic curve (power of 3). Matches the Ease Out Cubic
 * output of Ease Curves.
 */
float ease_out_cubic(float value) {
	float inverse_value = 1.0 - value;

	return 1.0 - (inverse_value * inverse_value * inverse_value);
}

/* Ease-in and out on a cubic curve (power of 3). Matches the
 * Ease In Out Cubic output of Ease Curves.
 */
float ease_in_out_cubic(float value) {
	float tail = -2.0 * value + 2.0;

	return (value < 0.5)
			? 4.0 * value * value * value
			: 1.0 - (tail * tail * tail) * 0.5;
}

/* Ease-in on a quintic curve (power of 5), steeper than cubic. Matches
 * the Ease In Quintic output of Ease Curves.
 */
float ease_in_quint(float value) {
	float v2 = value * value;

	return v2 * v2 * value;
}

/* Ease-out on a quintic curve (power of 5). Matches the Ease Out
 * Quintic output of Ease Curves.
 */
float ease_out_quint(float value) {
	float inverse_value = 1.0 - value;
	float v2 = inverse_value * inverse_value;

	return 1.0 - (v2 * v2 * inverse_value);
}

/* Ease-in and out on a quintic curve (power of 5). Matches the
 * Ease In Out Quintic output of Ease Curves.
 */
float ease_in_out_quint(float value) {
	float v2 = value * value;
	float tail = -2.0 * value + 2.0;
	float tail2 = tail * tail;

	return (value < 0.5)
			? 16.0 * v2 * v2 * value
			: 1.0 - (tail2 * tail2 * tail) * 0.5;
}
