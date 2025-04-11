extends Node

@export var fade_duration := 1.5
var audio_player: AudioStreamPlayer
var is_fading := false

func _ready():
	audio_player = AudioStreamPlayer.new()
	add_child(audio_player)
	audio_player.volume_db = -80

func fade_in(stream: AudioStream):
	if audio_player is AudioStreamPlayer and not is_fading:
		is_fading = true
		audio_player.stream = stream
		audio_player.volume_db = -80  # Inicia el volumen en -80 dB (prácticamente inaudible)
		audio_player.play()
		_fade_volume(0)  # Llevar el volumen a 0 dB (volumen normal) en fade_duration segundos
func fade_out():
	if audio_player is AudioStreamPlayer and not is_fading:
		is_fading = true
		_fade_volume(-80, true)  # Llevar el volumen a -80 dB en fade_duration segundos

func _fade_volume(target_volume: float, stop_on_complete: bool = false):
	var initial_volume := audio_player.volume_db
	var time_passed := 0.0
	
	while time_passed < fade_duration:
		var t := time_passed / fade_duration
		audio_player.volume_db = lerp(initial_volume, target_volume, t)
		await get_tree().create_timer(0.1).timeout
		time_passed += 0.1

	audio_player.volume_db = target_volume  # Asegurar el volumen final
	is_fading = false

	if stop_on_complete and target_volume == -80:
		audio_player.stop()
func lerp(a: float, b: float, weight: float) -> float:
	return a + weight * (b - a)
