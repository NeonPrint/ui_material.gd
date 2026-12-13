struct sdf_shape_result {
	float fill;
	float outline;
	float sdf;
	float sdf_outline;
};

/* Shared visual parameters for every SDF shape. */
struct sdf_shape_params {
	float glow_min;
	float glow_max;
	float stroke_thickness;
	bool is_stroke_thickness_relative_to_size;
};
