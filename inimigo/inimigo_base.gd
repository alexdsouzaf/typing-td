extends Node2D
class_name InimigoBase

@export var rl_palavra: RichTextLabel
@export var anim_sprite: AnimatedSprite2D

var _palavra: String
var marker_alvo: Marker2D
var _speed: float = 80

var _morto: bool = false
var _para_checar_palavra: bool = false

func _ready() -> void:
	SignalBus.check_word.connect(self._check_word)
	rl_palavra.text = _palavra

func _physics_process(delta: float) -> void:
	if marker_alvo == null || _morto: return

	global_position = global_position.move_toward(marker_alvo.global_position, _speed * delta)
	if global_position == marker_alvo.global_position:
		_fail()

func _check_word(param: String) -> void:
	if _para_checar_palavra: return

	var resultado: String = ""
	for i in range(_palavra.length()):
		var letra = _palavra[i]
		if i < param.length() && letra.to_lower() == param[i].to_lower():
			resultado += "[color=green]" + letra + "[/color]"
		else:
			resultado += letra

	rl_palavra.text = resultado

	if param.to_lower() == _palavra.to_lower():
		_para_checar_palavra = true
		SignalBus.word_completed.emit()
		SignalBus.dispara_ataque.emit(self )

func _fail() -> void:
	SignalBus.fail.emit()
	_play_morte()

func _reset() -> void:
	rl_palavra.text = _palavra

func _play_morte() -> void:
	rl_palavra.visible = false
	_morto = true
	anim_sprite.play("poof")

func _on_animated_sprite_2d_animation_finished() -> void:
	if anim_sprite.animation == "poof":
		queue_free()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area is Projetil:
		if area.palavra_alvo == _palavra:
			area.queue_free()
			_play_morte()
