extends Node2D

# Getting nodes
@onready var bird: CharacterBody2D = $Player
@onready var game_over_ui: Control = $"gameover/Game Over Screen"
@onready var background: Node2D = $Background
@onready var start_text: CanvasLayer = $"Start Text"
@onready var pipes: TileMapLayer = $Pipes
@export var pipe_scene: PackedScene
@onready var pipe_timer: Timer = $PipeTimer

# Pipe spawning variables
@export var pipe_spawn_x: float = 700.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bird.died.connect(_on_bird_died)
	bird.start_game.connect(_on_game_start)
	pipe_timer.timeout.connect(_on_pipe_timer_timeout)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_bird_died() -> void:
	game_over_ui.show_game_over()

func _on_game_start() -> void:
	background.start_scroll()
	start_text.hide()
	pipe_timer.start()
	pipes.unpause()

# Starts spawning pipes
func start_pipe_spawn() -> void:
	pipe_timer.start()

func stop_pipe_spawn() -> void:
	pipe_timer.stop()


func _on_pipe_timer_timeout() -> void:
	if pipes == null:
		return

	var pipe_instance: TileMapLayer = pipe_scene.instantiate()
	pipe_instance.position.x = pipe_spawn_x
	add_child(pipe_instance)
	print("New pipe instance created.")
