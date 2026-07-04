extends CanvasLayer

@onready var lives_label: Label = $HUD/LivesLabel
@onready var gold_label: Label = $HUD/GoldLabel
@onready var wave_label: Label = $HUD/WaveLabel
@onready var enemy_count_label: Label = $HUD/EnemyCountLabel
@onready var pause_button: Button = $HUD/PauseButton
@onready var wave_preview_panel: Panel = $WavePreviewPanel

func _ready():
	GameManager.connect("life_changed", self, "_on_life_changed")
	GameManager.connect("wave_started", self, "_on_wave_started")
	GameManager.connect("state_changed", self, "_on_state_changed")
	
	EconomyManager.connect("gold_changed", self, "_on_gold_changed")
	
	WaveManager.connect("wave_prepared", self, "_on_wave_prepared")
	
	update_lives(GameManager.player_lives)
	update_gold(EconomyManager.gold)
	update_wave(GameManager.current_wave)
	update_enemy_count(0)

func _on_life_changed(new_lives: int):
	update_lives(new_lives)

func _on_gold_changed(new_gold: int):
	update_gold(new_gold)

func _on_wave_started(wave_number: int):
	update_wave(wave_number)
	wave_preview_panel.visible = false

func _on_wave_prepared(wave_number: int, data: Dictionary):
	update_wave(wave_number - 1)
	wave_preview_panel.visible = true
	$WavePreviewPanel/WaveNumber.text = str(wave_number)
	$WavePreviewPanel/EnemyCount.text = str(data.enemy_count)

func _on_state_changed(new_state: GameManager.GameState):
	match new_state:
		GameManager.GameState.PRE_WAVE:
			wave_preview_panel.visible = true
		GameManager.GameState.GAME_OVER:
			wave_preview_panel.visible = false
		GameManager.GameState.VICTORY:
			wave_preview_panel.visible = false

func update_lives(lives: int):
	lives_label.text = "❤️: %d" % lives
	
	if lives <= 5:
		lives_label.modulate = Color(1, 0, 0)
	else:
		lives_label.modulate = Color(1, 1, 1)

func update_gold(gold: int):
	gold_label.text = "💰: %d" % gold

func update_wave(wave: int):
	wave_label.text = "🌊 %d/%d" % [wave, GameManager.max_waves]

func update_enemy_count(count: int):
	enemy_count_label.text = "👹: %d" % count

func _on_pause_button_pressed():
	GameManager.toggle_pause()
	pause_button.text = "▶️" if GameManager.is_paused else "⏸️"

func _on_start_wave_button_pressed():
	if GameManager.current_state == GameManager.GameState.PRE_WAVE:
		GameManager.start_wave()
