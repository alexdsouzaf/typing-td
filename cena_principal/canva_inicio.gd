extends CanvasLayer

@export var label_titulo: Label
@export var option_button_idioma: OptionButton

const _IDIOMAS: Dictionary = {
	"pt_BR": WordProvider.Language.PT_BR,
	"en": WordProvider.Language.EN,
}
const _LOCALES: Array[String] = ["pt_BR", "en"]

func _ready() -> void:
	await get_tree().process_frame
	_animar_titulo()

func _animar_titulo() -> void:
	label_titulo.pivot_offset = label_titulo.size / 2.0

	var cor: Tween = create_tween().set_loops()
	cor.tween_property(label_titulo, "modulate", Color(1.0, 0.8, 0.2), 0.8).set_ease(Tween.EASE_IN_OUT)
	cor.tween_property(label_titulo, "modulate", Color(1.0, 1.0, 1.0), 0.8).set_ease(Tween.EASE_IN_OUT)

	var rot: Tween = create_tween().set_loops()
	rot.tween_property(label_titulo, "rotation_degrees", 5.0, 0.7).from(-5.0).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	rot.tween_property(label_titulo, "rotation_degrees", -5.0, 0.7).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)

func _get_locale_selecionado() -> String:
	var idx: int = option_button_idioma.selected
	if idx >= 0 && idx < _LOCALES.size():
		return _LOCALES[idx]
	return _LOCALES[0]

func _on_option_button_idioma_item_selected(_index: int) -> void:
	TranslationServer.set_locale(_get_locale_selecionado())

func _on_button_iniciar_pressed() -> void:
	var locale: String = _get_locale_selecionado()
	var cena: CenaPrincipal = get_parent()
	cena.iniciar_jogo(_IDIOMAS.get(locale, WordProvider.Language.PT_BR))
	visible = false
