extends Control

# Get all components of the ui
@onready var quit_button: Button = $ColorRect/VBoxContainer/Quit
@onready var restart_button: Button = $ColorRect/VBoxContainer/Restart

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide() # Hide the game over ui until the game is actually over
	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func show_game_over() -> void:
	get_tree().paused = true # Pauses the game
	show() # Shows the ui
	restart_button.grab_focus() # Grabs the focus of controls

# Gets called when restart button is pressed
func _on_restart_pressed() -> void:
	get_tree().paused = false # Unpauses the game
	get_tree().reload_current_scene() # Reloads the game

# Gets called when quit button is pressed
func _on_quit_pressed() -> void:
	get_tree().quit() # Quits the game