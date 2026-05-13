extends Node

@export var audioPlayAcerto: AudioStreamPlayer
@export var audioPlayErro: AudioStreamPlayer
@export var audioPlayTyping: AudioStreamPlayer
@export var audioPlaySoundtrack: AudioStreamPlayer

var audioAcerto: Resource = preload("res://audios/Retro PickUp Coin 04_acerto.wav")
var audioSoundtrack: Resource = preload("res://audios/SeeingDouble.wav")
var audioErro: Resource = preload("res://audios/error_006_fail.ogg")
var audioTyping: Resource = preload("res://audios/drop_001_typing.ogg")

var pitch_digitos: float = 0.0
##aplicavel para combos
var pitch_acertos: float = 0.0

func _ready() -> void:
	audioPlayErro.stream = audioErro
	audioPlayAcerto.stream = audioAcerto
	audioPlayTyping.stream = audioTyping
	audioPlaySoundtrack.stream = audioSoundtrack

func _apply_bus_volume(bus_name: String, value: int) -> void:
	var idx: int = AudioServer.get_bus_index(bus_name)
	if idx == -1:
		return
	if value == 0:
		AudioServer.set_bus_mute(idx, true)
	else:
		AudioServer.set_bus_mute(idx, false)
		AudioServer.set_bus_volume_db(idx, linear_to_db(value / 10.0))

func apply_volumes() -> void:
	_apply_bus_volume("Master", SaveSystem.save_model.volume_master)
	_apply_bus_volume("Soundtrack", SaveSystem.save_model.volume_soundtrack)
	_apply_bus_volume("SFX", SaveSystem.save_model.volume_sfx)

func play_acerto() -> void:
	audioPlayAcerto.pitch_scale = 0.5 + pitch_acertos
	audioPlayAcerto.play()

func play_erro() -> void:
	audioPlayErro.pitch_scale = randf_range(0.5, 1.2)
	audioPlayErro.play()

func play_soundtrack() -> void:
	audioPlaySoundtrack.play()

func play_typing() -> void:
	audioPlayTyping.pitch_scale = 0.5 + pitch_digitos
	audioPlayTyping.play()
