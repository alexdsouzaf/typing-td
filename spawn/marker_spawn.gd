extends Marker2D
class_name Spawner

var _scene_inimigo: PackedScene = preload("res://monstro/monstro.tscn")
@export var cena_principal: CenaPrincipal

@export var delay_to_spawn: float = 0.5

@export var timer: Timer

func _ready() -> void:
	timer.start(cena_principal.get_spawn_interval())
	_spawnar()

func _on_timer_spawn_timeout() -> void:
	_spawnar()

func _spawnar() -> void:
	for x in cena_principal.quant_to_spawn:
		var _palavra: String = cena_principal.pega_palavra()
		var instancia: InimigoBase = _scene_inimigo.instantiate()
		instancia._palavra = _palavra
		instancia._speed = cena_principal.get_enemy_speed()
		instancia.position.y = randi_range(0, 640) # TODO pegar o tamanho da tela pra ser mais correto
		instancia.position.x = self.position.x
		instancia.marker_alvo = cena_principal.marker_alvo
		
		cena_principal.add_child.call_deferred(instancia)
		await get_tree().create_timer(delay_to_spawn).timeout
	timer.start(cena_principal.get_spawn_interval())
