extends Area2D
class_name Projetil

@export var sprite: Sprite2D
var alvo: Vector2
var _speed: int = 400
##pra nao destruir o inimigo incorreto junto ao passar pela colisao
var palavra_alvo: String

func _process(delta: float) -> void:
	sprite.rotate(1)
	global_position = global_position.move_toward(alvo, _speed * delta)
