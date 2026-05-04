extends CanvasLayer

@export var slider_soundtrack: HSlider
@export var slider_sfx: HSlider
@export var slider_ui: HSlider

func _ready() -> void:
	visible = false

func _unhandled_input(event: InputEvent) -> void:
	if visible && event is InputEventKey && event.is_pressed() && event.keycode == KEY_ESCAPE:
		_despausar()
		get_viewport().set_input_as_handled()

func mostrar() -> void:
	slider_soundtrack.value = SaveSystem.save_model.volume_soundtrack
	slider_sfx.value = SaveSystem.save_model.volume_sfx
	slider_ui.value = SaveSystem.save_model.volume_ui
	visible = true

func _despausar() -> void:
	visible = false
	get_tree().paused = false

func _on_slider_soundtrack_value_changed(value: float) -> void:
	SaveSystem.save_model.volume_soundtrack = int(value)
	AudioManager.apply_volumes()
	SaveSystem.save_data()

func _on_slider_sfx_value_changed(value: float) -> void:
	SaveSystem.save_model.volume_sfx = int(value)
	AudioManager.apply_volumes()
	SaveSystem.save_data()

func _on_slider_ui_value_changed(value: float) -> void:
	SaveSystem.save_model.volume_ui = int(value)
	AudioManager.apply_volumes()
	SaveSystem.save_data()

func _on_button_continuar_pressed() -> void:
	_despausar()
