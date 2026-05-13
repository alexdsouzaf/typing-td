extends Node2D
class_name CenaPrincipal

@export var label_digitacao: RichTextLabel
@export var label_pontos: Label
@export var marker_alvo: Marker2D
@export var canva_retry: CanvasLayer
@export var label_combo: Label

@export var label_fim_titulo: Label
@export var label_fim_pontuacao: Label
@export var label_fim_highscore: Label
@export var label_fim_novo_record_pontuacao: Label
@export var label_fim_melhor_combo: Label
@export var label_fim_novo_record_combo: Label

@export var heart_1: TextureRect
@export var heart_2: TextureRect
@export var heart_3: TextureRect

@export var camera: Camera2D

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
const TIER_THRESHOLDS: Array[int] = [5, 10, 20, 30, 40, 50]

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
			_: return 2

func get_enemy_speed() -> float:
	match _get_tier():
		0: return 80.0
		1: return 100.0
		2: return 120.0
		3: return 150.0
		4: return 250.0
		5: return 275.0
		_: return 300.0

func get_spawn_interval() -> float:
	match _get_tier():
		0: return 3.0
		1: return 2.5
		_: return 2.0

func _get_word_difficulty() -> WordProvider.Difficulty:
	match _get_tier():
		0, 1: return WordProvider.Difficulty.EASY
		2: return WordProvider.Difficulty.MEDIUM
		3: return WordProvider.Difficulty.HARD
		_: return WordProvider.Difficulty.HARD

func _ready() -> void:
	SaveSystem.load_data()
	AudioManager.apply_volumes()
	AudioManager.play_soundtrack()
	SignalBus.word_completed.connect(self._word_completed)
	SignalBus.fail.connect(self._fail)
	_update_hearts()
	# Pause until user starts game from the start screen
	get_tree().paused = true

func iniciar_jogo(lang: WordProvider.Language) -> void:
	language = lang
	PauseManager.ativo = true
	get_tree().paused = false

func pega_palavra() -> String:
	return _word_provider.get_word(language, _get_word_difficulty())

func _input(event: InputEvent) -> void:
	if _acabou: return

	if event is InputEventKey && event.is_pressed():
		if event.keycode == KEY_TAB:
			label_digitacao.text = ""
			AudioManager.pitch_digitos = 0.0
			_check_word()
			get_viewport().set_input_as_handled()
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

	if _combo >= 2:
		label_combo.modulate.a = 1
		label_combo.text = tr("COMBO_PREFIXO") + str(_combo)
		_efeito_combo()
	AudioManager.pitch_digitos = 0.0
	AudioManager.pitch_acertos += 0.1
	AudioManager.play_acerto()

func _update_hearts() -> void:
	heart_1.visible = _lifes >= 1
	heart_2.visible = _lifes >= 2
	heart_3.visible = _lifes >= 3

func _get_heart_por_indice(idx: int) -> TextureRect:
	match idx:
		1: return heart_1
		2: return heart_2
		3: return heart_3
	return null

func _fail() -> void:
	if _acabou: return
	_lifes -= 1
	var coracao_perdido: TextureRect = _get_heart_por_indice(_lifes + 1)
	_update_hearts()
	if coracao_perdido != null:
		coracao_perdido.visible = true
		_animar_coracao_perdido(coracao_perdido)
	_tremer_camera()
	_maior_combo = max(_maior_combo, _combo)
	_combo = 0
	AudioManager.pitch_acertos = 0.0
	AudioManager.play_erro()
	_perde_efeito_combo()
	if _lifes <= 0:
		_acabou = true
		PauseManager.ativo = false
		_show_retry()


func _retry() -> void:
	get_tree().reload_current_scene()

func _on_button_pressed() -> void:
	_retry()

func _show_retry() -> void:
	var combo_final: int = max(_maior_combo, _combo)

	var novo_record_pontuacao: bool = _pontos > SaveSystem.save_model.highscore
	var novo_record_combo: bool = combo_final > SaveSystem.save_model.combo

	if novo_record_pontuacao:
		SaveSystem.save_model.highscore = _pontos
	if novo_record_combo:
		SaveSystem.save_model.combo = combo_final
	SaveSystem.save_data()
	label_fim_pontuacao.text = tr("PONTUACAO_PREFIXO") + str(_pontos)
	label_fim_highscore.text = tr("MELHOR_PONTUACAO_PREFIXO") + str(SaveSystem.save_model.highscore)
	label_fim_melhor_combo.text = tr("MAIOR_COMBO_PREFIXO") + str(SaveSystem.save_model.combo)
	label_fim_novo_record_pontuacao.visible = novo_record_pontuacao
	label_fim_novo_record_combo.visible = novo_record_combo

	canva_retry.visible = true

	_animar_titulo()

	if novo_record_pontuacao:
		_pulsar_label(label_fim_novo_record_pontuacao)
	if novo_record_combo:
		_pulsar_label(label_fim_novo_record_combo)

func _animar_titulo() -> void:
	var t: Tween = create_tween().set_loops()
	t.tween_property(label_fim_titulo, "modulate", Color(1.0, 0.8, 0.2), 0.8).set_ease(Tween.EASE_IN_OUT)
	t.tween_property(label_fim_titulo, "modulate", Color(1.0, 1.0, 1.0), 0.8).set_ease(Tween.EASE_IN_OUT)

func _pulsar_label(label: Label) -> void:
	label.pivot_offset = label.size / 2.0
	var t: Tween = create_tween().set_loops()
	t.tween_property(label, "scale", Vector2(1.15, 1.15), 0.5).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	t.tween_property(label, "scale", Vector2(1.0, 1.0), 0.5).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)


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

func _animar_coracao_perdido(heart: TextureRect) -> void:
	heart.pivot_offset = heart.size / 2.0
	var t: Tween = create_tween()
	t.tween_property(heart, "rotation_degrees", -15.0, 0.05)
	t.tween_property(heart, "rotation_degrees", 15.0, 0.10)
	t.tween_property(heart, "rotation_degrees", -10.0, 0.08)
	t.tween_property(heart, "rotation_degrees", 10.0, 0.08)
	t.tween_property(heart, "rotation_degrees", 0.0, 0.05)
	t.tween_callback(func(): if is_instance_valid(heart): heart.hide())

func _tremer_camera() -> void:
	if camera == null: return
	var t: Tween = create_tween()
	t.tween_property(camera, "offset", Vector2(-8.0, 0.0), 0.05)
	t.tween_property(camera, "offset", Vector2(8.0, 0.0), 0.08)
	t.tween_property(camera, "offset", Vector2(-5.0, 0.0), 0.06)
	t.tween_property(camera, "offset", Vector2(5.0, 0.0), 0.06)
	t.tween_property(camera, "offset", Vector2.ZERO, 0.05)
