#include "../utilities/time.gdshaderinc"
#include "../utilities/ping_pong.gdshaderinc"

struct sdf_wave_result {
	float cosine;
	float frac;
	float ping_pong;
	float raw;
};

sdf_wave_result sdf_wave(float sdf_input, float repetitions, float motion) {
	sdf_wave_result result;

	float expanded = (sdf_input - motion) * repetitions;

	result.raw = expanded;
	result.cosine = (cos(expanded * TAU) * 0.5) + 0.5;
	result.frac = fract(expanded);
	result.ping_pong = ping_pong(expanded, 1.0, 1.0).result;

	return result;
}

sdf_wave_result sdf_wave(float sdf_input) {
	return sdf_wave(sdf_input, 3.0, loop_0_1(0.5));
}
