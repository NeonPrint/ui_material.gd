#include "sdf_shape.gdshaderinc"

sdf_shape_result sdf_hexagon(
		vec2 uv,
		float radius,
		sdf_shape_params params,
		float corner_roundness) {
	sdf_shape_result result;

	float corner_radius = radius * 0.8660254 * corner_roundness;
	float base_radius = radius - corner_radius;

	vec3 k = vec3(-0.8660254, 0.5, 0.57735027);
	vec2 p = abs((uv - vec2(0.5)) * 2.0);
	p -= 2.0 * min(dot(k.xy, p), 0.0) * k.xy;
	p -= vec2(clamp(p.x, -k.z * base_radius, k.z * base_radius), base_radius);
	result.sdf = length(p) * sign(p.y) - corner_radius;

	float stroke = params.is_stroke_thickness_relative_to_size
			? radius * params.stroke_thickness
			: params.stroke_thickness;

	result.sdf_outline = abs(result.sdf) - stroke;

	result.fill = 1.0 - smoothstep(params.glow_min, params.glow_max, result.sdf);

	float outline_sdf = max(result.sdf_outline, result.sdf);
	result.outline = 1.0 - smoothstep(params.glow_min, params.glow_max, outline_sdf);

	return result;
}

sdf_shape_result sdf_hexagon(vec2 uv) {
	sdf_shape_params params;
	params.glow_min = 0.0;
	params.glow_max = 0.0;
	params.stroke_thickness = 0.1;
	params.is_stroke_thickness_relative_to_size = true;
	return sdf_hexagon(uv, 0.5, params, 0.0);
}
