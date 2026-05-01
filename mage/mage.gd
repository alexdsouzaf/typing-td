extends Node2D
class_name Mago

@export var anim_sprite: AnimatedSprite2D

var projetil = preload("res://projetil/projetil.tscn")

func _ready() -> void:
	SignalBus.dispara_ataque.connect(self._ataca)

func _ataca(param: InimigoBase) -> void:
	var instancia: Projetil = projetil.instantiate()
	instancia.alvo = param.global_position
	instancia.palavra_alvo = param._palavra
	anim_sprite.play("attack")
	add_child(instancia)


func _on_animated_sprite_2d_animation_finished() -> void:
	if anim_sprite.animation == "attack":
		anim_sprite.play("idle")
