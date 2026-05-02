extends Marker2D
class_name Spawner

var _scene_inimigo: PackedScene = preload("res://monstro/monstro.tscn")
@export var cena_principal: CenaPrincipal

@export var timer: Timer

func _ready() -> void:
	timer.start(cena_principal.get_spawn_interval())
	_spawnar()

func _on_timer_spawn_timeout() -> void:
	_spawnar()

func _spawnar() -> void:

	var _palavra: String = cena_principal.pega_palavra()
	var instancia: InimigoBase = _scene_inimigo.instantiate()
	instancia._palavra = _palavra
	instancia._speed = cena_principal.get_enemy_speed()
	instancia.position.y = self.position.y
	instancia.position.x = self.position.x
	instancia.marker_alvo = cena_principal.marker_alvo
	
	cena_principal.add_child.call_deferred(instancia)
	timer.start(cena_principal.get_spawn_interval())
