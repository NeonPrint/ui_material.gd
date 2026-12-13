#include "sdf_shape.gdshaderinc"

sdf_shape_result sdf_circle(
		vec2 uv,
		float size,
		sdf_shape_params params) {
	sdf_shape_result result;

	vec2 centered_uv = (uv - vec2(0.5)) * 2.0;
	result.sdf = length(centered_uv) - size;

	float stroke = params.is_stroke_thickness_relative_to_size
			? size * params.stroke_thickness
			: params.stroke_thickness;

	result.sdf_outline = abs(result.sdf) - stroke;

	result.fill = 1.0 - smoothstep(params.glow_min, params.glow_max, result.sdf);

	float outline_sdf = max(result.sdf_outline, result.sdf);
	result.outline = 1.0 - smoothstep(params.glow_min, params.glow_max, outline_sdf);

	return result;
}

sdf_shape_result sdf_circle(vec2 uv) {
	sdf_shape_params params;
	params.glow_min = 0.0;
	params.glow_max = 0.0;
	params.stroke_thickness = 0.1;
	params.is_stroke_thickness_relative_to_size = true;
	return sdf_circle(uv, 0.5, params);
}
