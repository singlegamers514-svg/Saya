extends AudioStreamPlayer3D

const SAMPLE_RATE: float = 22050.0
const DURATION: float = 0.48

func play_chime() -> void:
	var generator := AudioStreamGenerator.new()
	generator.mix_rate = int(SAMPLE_RATE)
	generator.buffer_length = 0.6
	stream = generator
	volume_db = -13.0
	max_distance = 18.0
	unit_size = 5.0
	play()
	await get_tree().process_frame
	var playback := get_stream_playback() as AudioStreamGeneratorPlayback
	if playback == null:
		return
	var frame_count := int(SAMPLE_RATE * DURATION)
	var samples := PackedVector2Array()
	samples.resize(frame_count)
	for frame in range(frame_count):
		var time := float(frame) / SAMPLE_RATE
		var envelope := exp(-time * 7.0)
		var tone := sin(TAU * 880.0 * time) * 0.52
		tone += sin(TAU * 1320.0 * time) * 0.28
		tone += sin(TAU * 1760.0 * time) * 0.12
		var sample := tone * envelope * 0.16
		samples[frame] = Vector2(sample, sample)
	playback.push_buffer(samples)
