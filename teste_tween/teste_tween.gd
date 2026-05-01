extends Control

@export var label: Label

func _on_button_pressed() -> void:
	_teste()


func _teste() -> void:
	var t: Tween = create_tween()
	t.tween_property(label, "modulate:a", 0.0, 2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_LINEAR)



func _efeito_combo() -> void:
	var t: Tween = create_tween()
	t.tween_property(label, "scale", Vector2(1.5, 1.5), 0.2).set_trans(Tween.TRANS_BOUNCE)
	t.parallel().tween_property(label, "modulate", Color(155, 0, 0), 0.2).set_trans(Tween.TRANS_LINEAR)

	t.tween_property(label, "scale", Vector2(1, 1), 0.2).set_delay(0.2)

func _perde_efeito_combo() -> void:
	var t: Tween = create_tween()
	t.tween_property(label, "modulate", Color(255, 255, 255), 1).set_trans(Tween.TRANS_LINEAR)