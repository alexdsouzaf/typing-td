extends CanvasLayer

@export var label_titulo: Label

func _ready() -> void:
	await get_tree().process_frame
	_animar_titulo()

func _animar_titulo() -> void:
	label_titulo.pivot_offset = label_titulo.size / 2.0

	var cor: Tween = create_tween().set_loops()
	cor.tween_property(label_titulo, "modulate", Color(1.0, 0.8, 0.2), 0.8).set_ease(Tween.EASE_IN_OUT)
	cor.tween_property(label_titulo, "modulate", Color(1.0, 1.0, 1.0), 0.8).set_ease(Tween.EASE_IN_OUT)

	var rot: Tween = create_tween().set_loops()
	rot.tween_property(label_titulo, "rotation_degrees", 5.0, 0.7).from(0.0).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	rot.tween_property(label_titulo, "rotation_degrees", -5.0, 0.7).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	rot.tween_property(label_titulo, "rotation_degrees", 0.0, 0.4).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)

func _on_button_iniciar_pressed() -> void:
	var cena: CenaPrincipal = get_parent()
	cena.iniciar_jogo(WordProvider.Language.PT_BR)
	visible = false
