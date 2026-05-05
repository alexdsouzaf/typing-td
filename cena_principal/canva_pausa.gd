extends CanvasLayer

@export var slider_master: HSlider
@export var slider_soundtrack: HSlider
@export var slider_sfx: HSlider

func _ready() -> void:
	visible = false
	PauseManager.pausa_mudou.connect(_ao_mudar_pausa)

func _ao_mudar_pausa(pausado: bool) -> void:
	if pausado:
		slider_master.value = SaveSystem.save_model.volume_master
		slider_soundtrack.value = SaveSystem.save_model.volume_soundtrack
		slider_sfx.value = SaveSystem.save_model.volume_sfx
		visible = true
	else:
		SaveSystem.save_data()
		visible = false

func _on_slider_master_value_changed(value: float) -> void:
	SaveSystem.save_model.volume_master = int(value)
	AudioManager.apply_volumes()

func _on_slider_soundtrack_value_changed(value: float) -> void:
	SaveSystem.save_model.volume_soundtrack = int(value)
	AudioManager.apply_volumes()

func _on_slider_sfx_value_changed(value: float) -> void:
	SaveSystem.save_model.volume_sfx = int(value)
	AudioManager.apply_volumes()

func _on_button_continuar_pressed() -> void:
	PauseManager.despausar()
