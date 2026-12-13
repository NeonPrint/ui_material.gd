struct stepped_gradient_result {
	float range;
	float difference;
};

/* Turns a gradient into discrete steps like Posterize. range keeps the
 * initial range so the last step reaches the original maximum;
 * difference spaces steps at 1/num_steps. Matches Stepped Gradient. */
stepped_gradient_result stepped_gradient(float gradient, float num_steps) {
	float t = floor(gradient * num_steps);

	stepped_gradient_result result;
	result.range = t / max(num_steps - 1.0, 0.01);
	result.difference = t / num_steps;

	return result;
}

stepped_gradient_result stepped_gradient(float gradient, uint num_steps) {
	return stepped_gradient(gradient, float(num_steps));
}
