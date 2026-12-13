#include "sdf_shape.gdshaderinc"

sdf_shape_result sdf_triangle(
		vec2 uv,
		float radius,
		sdf_shape_params params,
		float corner_roundness) {
	sdf_shape_result result;

	const float sqrt3 = 1.7320508;

	vec2 centered_uv = (uv - vec2(0.5)) * 2.0;

	float stroke = params.is_stroke_thickness_relative_to_size
			? radius * params.stroke_thickness
			: params.stroke_thickness;
	stroke /= sqrt3;

	float size_with_roundness = radius - corner_roundness;
	float corner_radius = corner_roundness / sqrt3;

	vec2 p;
	p.x = abs(centered_uv.x) - size_with_roundness;
	p.y = -centered_uv.y + radius * (0.7 - sqrt3 * 0.25);
	p.y += size_with_roundness / sqrt3;
	if (p.x + sqrt3 * p.y > 0.0) {
		p = vec2(p.x - sqrt3 * p.y, -sqrt3 * p.x - p.y) * 0.5;
	}
	p.x -= clamp(p.x, -2.0 * size_with_roundness, 0.0);
	result.sdf = -length(p) * sign(p.y) - corner_radius;

	result.sdf_outline = abs(result.sdf) - stroke;

	result.fill = 1.0 - smoothstep(params.glow_min, params.glow_max, result.sdf);

	float outline_sdf = max(result.sdf_outline, result.sdf);
	result.outline = 1.0 - smoothstep(params.glow_min, params.glow_max, outline_sdf);

	return result;
}

sdf_shape_result sdf_triangle(vec2 uv) {
	sdf_shape_params params;
	params.glow_min = 0.0;
	params.glow_max = 0.0;
	params.stroke_thickness = 0.1;
	params.is_stroke_thickness_relative_to_size = true;
	return sdf_triangle(uv, 0.5, params, 0.0);
}
