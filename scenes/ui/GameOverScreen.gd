extends CanvasLayer

@onready var game_over_label: Label = $GameOverPanel/GameOverLabel
@onready var score_label: Label = $GameOverPanel/ScoreLabel
@onready var wave_label: Label = $GameOverPanel/WaveLabel
@onready var retry_button: Button = $GameOverPanel/RetryButton
@onready var menu_button: Button = $GameOverPanel/MenuButton

func _ready():
	visible = false
	
	GameManager.connect("game_over", self, "_on_game_over")
	
	retry_button.connect("pressed", self, "_on_retry_pressed")
	menu_button.connect("pressed", self, "_on_menu_pressed")

func _on_game_over():
	visible = true
	score_label.text = "得分: %d" % GameManager.total_score
	wave_label.text = "到达波次: %d" % GameManager.current_wave

func _on_retry_pressed():
	visible = false
	GameManager.reset_game()
	start_new_game()

func _on_menu_pressed():
	visible = false
	GameManager.reset_game()

func start_new_game():
	var main_scene = load("res://scenes/main/Main.tscn")
	if main_scene:
		get_tree().change_scene_to_packed(main_scene)
