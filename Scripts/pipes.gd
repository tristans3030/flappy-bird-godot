extends TileMapLayer

# Pipe settings
@export var speed: float = 120.0
@export var min_y: float = 200.0
@export var max_y: float = 310.0
@export var despawn_x: float = -300

# Pipe variables
var paused: bool = true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Picks a random height
	position.y = randf_range(min_y, max_y)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not paused:
		position.x -= speed * delta

		if position.x < despawn_x:
			queue_free()

func unpause() -> void:
	paused = false

func pause() -> void:
	paused = true
