extends Node2D
class_name CenaPrincipal

@export var label_digitacao: RichTextLabel
@export var label_pontos: Label
@export var marker_alvo: Marker2D
@export var canva_retry: CanvasLayer
@export var timer_combo: Timer
@export var label_combo: Label

@export var language: WordProvider.Language = WordProvider.Language.PT_BR

var _pontos: int
var _lifes: int = 3

var _word_provider: WordProvider = WordProvider.new()

var _acabou: bool = false

var _combo: int = 0
var _maior_combo: int = 0

# Difficulty tiers driven by score:
# Tier 0 ( 0– 4): easy words,   speed  80, quant 1, interval 3.0 s
# Tier 1 ( 5– 9): easy words,   speed  90, quant 2, interval 2.5 s
# Tier 2 (10–19): medium words,  speed 100, quant 2, interval 2.0 s
# Tier 3 (20–29): medium words,  speed 120, quant 3, interval 1.5 s
# Tier 4 (30+):   hard words,    speed 140, quant 3, interval 1.0 s
const TIER_THRESHOLDS: Array[int] = [5, 10, 20, 30]

var _tier: int = 0

func _get_tier() -> int:
	return _tier

func _update_tier() -> void:
	var new_tier: int = 0
	for i in TIER_THRESHOLDS.size():
		if _pontos >= TIER_THRESHOLDS[i]:
			new_tier = i + 1
	_tier = new_tier

var quant_to_spawn: int:
	get:
		match _get_tier():
			0: return 1
			1, 2: return 2
			_: return 3

func get_enemy_speed() -> float:
	match _get_tier():
		0: return 80.0
		1: return 90.0
		2: return 100.0
		3: return 120.0
		_: return 140.0

func get_spawn_interval() -> float:
	match _get_tier():
		0: return 3.0
		1: return 2.5
		2: return 2.0
		3: return 1.5
		_: return 1.0

func _get_word_difficulty() -> WordProvider.Difficulty:
	match _get_tier():
		0, 1: return WordProvider.Difficulty.EASY
		2, 3: return WordProvider.Difficulty.MEDIUM
		_: return WordProvider.Difficulty.HARD

func _ready() -> void:
	SignalBus.word_completed.connect(self._word_completed)
	SignalBus.fail.connect(self._fail)

func pega_palavra() -> String:
	return _word_provider.get_word(language, _get_word_difficulty())

func _input(event: InputEvent) -> void:
	if _acabou: return

	if event is InputEventKey && event.is_pressed():
		if event.keycode == KEY_ESCAPE:
			label_digitacao.text = ""
			AudioManager.pitch_digitos = 0.0
			_check_word()
		# elif event.keycode == KEY_SPACE:
		# 	label_digitacao.text += " "
		elif event.keycode == KEY_BACKSPACE && !label_digitacao.text.is_empty():
			label_digitacao.text = label_digitacao.text.erase(label_digitacao.text.length() - 1, 1)
			AudioManager.pitch_digitos -= 0.1
			_check_word()
		elif (event.unicode >= 65 && event.unicode <= 90) || (event.unicode >= 97 && event.unicode <= 122):
			label_digitacao.text += OS.get_keycode_string(event.key_label)
			AudioManager.pitch_digitos += 0.1
			AudioManager.play_typing()
			_check_word()

func _check_word() -> void:
	SignalBus.check_word.emit(label_digitacao.text)

func _word_completed() -> void:
	_pontos += 1
	_update_tier()
	_combo += 1
	label_pontos.text = str(_pontos)
	_efeito_ponto()
	label_digitacao.text = ""

	if timer_combo.is_stopped():
		timer_combo.start()
	else:
		timer_combo.start()

	label_combo.modulate.a = 1
	label_combo.text = "Combo " + str(_combo)
	_efeito_combo()
	AudioManager.pitch_digitos = 0.0
	AudioManager.pitch_acertos += 0.1
	AudioManager.play_acerto()

func _fail() -> void:
	_lifes -= 1
	AudioManager.pitch_acertos = 0.0
	if _lifes <= 0:
		_acabou = true
		_show_retry()


func _retry() -> void:
	get_tree().reload_current_scene()

func _on_button_pressed() -> void:
	_retry()

func _show_retry() -> void:
	canva_retry.visible = true
	SaveSystem.save_model.combo = _maior_combo
	SaveSystem.save_model.highscore = _pontos
	SaveSystem.save_data()


func _on_timer_combo_timeout() -> void:
	_maior_combo = _combo
	_combo = 0
	AudioManager.pitch_acertos = 0.0
	_perde_efeito_combo()

func _efeito_combo() -> void:
	if tween_combo_perde_efeito != null: tween_combo_perde_efeito.kill()
	var t: Tween = create_tween()
	t.tween_property(label_combo, "scale", Vector2(1.5, 1.5), 0.2).set_trans(Tween.TRANS_BOUNCE)
	label_combo.modulate = Color(155, 0, 0)

	t.tween_property(label_combo, "scale", Vector2(1, 1), 0.2).from(Vector2(1.5, 1.5))

var tween_combo_perde_efeito: Tween
func _perde_efeito_combo() -> void:
	if tween_combo_perde_efeito != null: tween_combo_perde_efeito.kill()

	tween_combo_perde_efeito = create_tween()
	tween_combo_perde_efeito.tween_property(label_combo, "modulate:a", 0.0, 2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_LINEAR)
	tween_combo_perde_efeito.parallel().tween_property(label_combo, "text", "", 2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_LINEAR)


func _efeito_ponto() -> void:
	var tween: Tween = create_tween()
	var pos_y = label_pontos.position.y
	var pos_y_up = pos_y - 20
	tween.tween_property(label_pontos, "position:y", pos_y_up, 0.1)
	tween.tween_property(label_pontos, "position:y", pos_y, 0.1).from(pos_y_up)
