extends CanvasLayer

@onready var victory_label: Label = $VictoryPanel/VictoryLabel
@onready var score_label: Label = $VictoryPanel/ScoreLabel
@onready var retry_button: Button = $VictoryPanel/RetryButton
@onready var menu_button: Button = $VictoryPanel/MenuButton

func _ready():
	visible = false
	
	GameManager.connect("victory", self, "_on_victory")
	
	retry_button.connect("pressed", self, "_on_retry_pressed")
	menu_button.connect("pressed", self, "_on_menu_pressed")

func _on_victory():
	visible = true
	score_label.text = "最终得分: %d" % GameManager.total_score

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
