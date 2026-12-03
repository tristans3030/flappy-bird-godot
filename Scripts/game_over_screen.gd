extends Control

# Get all components of the ui
@onready var quit_button: Button = $ColorRect/VBoxContainer/Quit
@onready var restart_button: Button = $ColorRect/VBoxContainer/Restart
@onready var score_label: Label = $ColorRect/VBoxContainer/ScoreContainer/Score
@onready var high_score_label: Label = $"ColorRect/VBoxContainer/ScoreContainer/High Score"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide() # Hide the game over ui until the game is actually over
	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func show_game_over(score: int, high_score: int) -> void:
	get_tree().paused = true # Pauses the game
	score_label.text = "Score: " + str(score)
	high_score_label.text = "Hi: " + str(high_score)
	show() # Shows the ui
	restart_button.grab_focus() # Grabs the focus of controls

# Gets called when restart button is pressed
func _on_restart_pressed() -> void:
	get_tree().paused = false # Unpauses the game
	get_tree().reload_current_scene() # Reloads the game

# Gets called when quit button is pressed
func _on_quit_pressed() -> void:
	get_tree().quit() # Quits the game

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		print("Mouse click at: ", event.position, " | Hovered: ", get_viewport().gui_get_hovered_control())
