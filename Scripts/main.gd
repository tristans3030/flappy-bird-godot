extends Node2D

@onready var bird: CharacterBody2D = $Player
@onready var game_over_ui: Control = $"gameover/Game Over Screen"
@onready var background: Node2D = $Background
@onready var start_text: CanvasLayer = $"Start Text"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bird.died.connect(_on_bird_died)
	bird.start_game.connect(_on_game_start)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_bird_died() -> void:
	game_over_ui.show_game_over()

func _on_game_start() -> void:
	background.start_scroll()
	start_text.hide()
