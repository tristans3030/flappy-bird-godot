extends Node2D

# Signals
signal cleared_pipe

# Nodes
@onready var pipe_scene = preload("res://Scenes/pipe.tscn")
@onready var pipe_timer: Timer = $PipeTimer



# Pipe settings
@export var speed: float = 50.0 # Speed of pipes in px/sec
@export var min_y: float = 200.0
@export var max_y: float = 310.0
@export var despawn_x: float = -300

# Pipe variables
@export var paused: bool = false # Stops pipe movement

# Pipe spawning variables
@export var pipe_spawn_x: float = 700.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pipe_timer.timeout.connect(_on_pipe_timer_timeout)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass





# Starts spawning pipes
func start_pipe_spawn() -> void:
	pipe_timer.start()

func stop_pipe_spawn() -> void:
	pipe_timer.stop()


func _on_pipe_timer_timeout() -> void:
	

	var pipe_instance: TileMapLayer = pipe_scene.instantiate()
	
	add_child(pipe_instance)
	pipe_instance.global_position.x = pipe_spawn_x
	print("New pipe instance created at position ", pipe_instance.global_position)

