#include "../utilities/aspect_ratio.gdshaderinc"
#include "../utilities/weighted_corners.gdshaderinc"
#include "sdf_shape.gdshaderinc"

sdf_shape_result sdf_box(
		vec2 uv,
		vec2 size,
		sdf_shape_params params,
		vec4 corner_radiuses,
		float dimension_to_pick_for_stroke,
		vec2 aspect_ratio) {
	// Remap coord space from 0 1 to -1 1, subtract size, then apply aspect ratio
	// so size stays in container coordinates while corners and strokes stay even.
	vec2 centered_uv = abs((uv - vec2(0.5)) * 2.0);

	float picked_dimension = mix(size.x, size.y, dimension_to_pick_for_stroke);
	float stroke = params.is_stroke_thickness_relative_to_size
			? picked_dimension * params.stroke_thickness
			: params.stroke_thickness;

	float corner_radius = weighted_corners(uv, corner_radiuses);

	vec2 q = (centered_uv - size) * aspect_ratio + corner_radius;

	float sdf = length(max(q, vec2(0.0))) + min(max(q.x, q.y), 0.0) - corner_radius;
	float sdf_outline = abs(sdf) - stroke;
	float outline_sdf = max(sdf_outline, sdf);

	sdf_shape_result result;
	result.sdf = sdf;
	result.sdf_outline = sdf_outline;
	result.fill = 1.0 - smoothstep(params.glow_min, params.glow_max, sdf);
	result.outline = 1.0 - smoothstep(params.glow_min, params.glow_max, outline_sdf);

	return result;
}

sdf_shape_result sdf_box(
		vec2 uv,
		vec2 size,
		sdf_shape_params params,
		vec4 corner_radiuses,
		float dimension_to_pick_for_stroke,
		bool keep_aspect_ratio) {
	vec2 ratio = keep_aspect_ratio ? get_aspect_ratio(uv).ratio : vec2(1.0);
	return sdf_box(uv, size, params, corner_radiuses, dimension_to_pick_for_stroke, ratio);
}

sdf_shape_result sdf_box(vec2 uv) {
	sdf_shape_params params;
	params.glow_min = 0.0;
	params.glow_max = 0.01;
	params.stroke_thickness = 0.1;
	params.is_stroke_thickness_relative_to_size = true;
	return sdf_box(uv, vec2(0.5), params, vec4(0.0), 0.0, true);
}