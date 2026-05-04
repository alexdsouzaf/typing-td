extends Node

signal pausa_mudou(pausado: bool)

var ativo: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _unhandled_input(event: InputEvent) -> void:
	if not ativo:
		return
	if event is InputEventKey && event.is_pressed() && !event.is_echo():
		if event.keycode == KEY_ESCAPE:
			_alternar_pausa()
			get_viewport().set_input_as_handled()

func _alternar_pausa() -> void:
	var novo: bool = !get_tree().paused
	get_tree().paused = novo
	pausa_mudou.emit(novo)

func despausar() -> void:
	if get_tree().paused:
		get_tree().paused = false
		pausa_mudou.emit(false)
