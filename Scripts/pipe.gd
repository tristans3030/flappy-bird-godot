extends TileMapLayer

@export var paused: bool = false
@onready var score_area: CollisionShape2D = $ScoreArea/CollisionShape2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var pipes := get_parent()
	# Picks a random height
	global_position.y = randf_range(pipes.min_y, pipes.max_y)
		   

# Unpause and pause functions for pipe movement
func unpause() -> void:
	paused = false

func pause() -> void:
	paused = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var pipes := get_parent()
	if not pipes.paused:
		position.x -= pipes.speed * delta

		if position.x < pipes.despawn_x:
			print("Pipe freed from memory")
			queue_free()

			



