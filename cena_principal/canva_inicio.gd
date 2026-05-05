extends CanvasLayer

@export var label_titulo: Label
@export var option_idioma: OptionButton

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_animar_titulo()

func _animar_titulo() -> void:
	label_titulo.pivot_offset = label_titulo.size / 2.0
	var t: Tween = create_tween().set_loops()
	t.tween_property(label_titulo, "modulate", Color(1.0, 0.8, 0.2), 0.8).set_ease(Tween.EASE_IN_OUT)
	t.tween_property(label_titulo, "modulate", Color(1.0, 1.0, 1.0), 0.8).set_ease(Tween.EASE_IN_OUT)

func _on_button_iniciar_pressed() -> void:
	var language: WordProvider.Language
	match option_idioma.selected:
		1:
			language = WordProvider.Language.EN
		_:
			language = WordProvider.Language.PT_BR
	var cena: CenaPrincipal = get_parent()
	cena.iniciar_jogo(language)
	visible = false
