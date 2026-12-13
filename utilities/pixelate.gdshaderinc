/* Snaps coordinates into discrete cells, two-dimensional Posterize.
 * Pairs well with Grid Tiling and Random to vary values per cell.
 * Matches Pixelate. */
vec2 uv_pixelate(vec2 uv, vec2 num_pixels) {
	return floor(uv * num_pixels) / num_pixels;
}

vec2 uv_pixelate(vec2 uv, float num_pixels) {
	return uv_pixelate(uv, vec2(num_pixels));
}
