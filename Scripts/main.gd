extends Node2D

# Getting nodes
@onready var bird: CharacterBody2D = $Player
@onready var game_over_ui: Control = $"gameover/Game Over Screen"
@onready var background: Node2D = $Background
@onready var start_text: CanvasLayer = $"Start Text"
@onready var pipes: Node2D = $Pipes
@export var pipe_scene: PackedScene
@onready var pipe_timer: Timer = $Pipes/PipeTimer
@onready var score_gui: CanvasLayer = $Score

# Score
"""var score: int = scoreManager.score # The score
var high_score: int = scoreManager.high_score # High score"""




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scoreManager.reset_score()
	scoreManager.load_high_score()
	bird.died.connect(_on_bird_died)
	bird.start_game.connect(_on_game_start)
	pipes.cleared_pipe.connect(_on_pipe_clear)

	score_gui.set_score(scoreManager.score)
	score_gui.set_high_score(scoreManager.high_score)
	



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_bird_died() -> void:
	game_over_ui.show_game_over(scoreManager.score, scoreManager.high_score)

func _on_game_start() -> void:
	background.start_scroll()
	start_text.hide()
	pipes.start_pipe_spawn()

func _on_pipe_clear() -> void:
	scoreManager.add_point(1)

	score_gui.set_score(scoreManager.score)
	score_gui.set_high_score(scoreManager.high_score)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		print("Mouse click at: ", event.position, " | Hovered: ", get_viewport().gui_get_hovered_control())

	
