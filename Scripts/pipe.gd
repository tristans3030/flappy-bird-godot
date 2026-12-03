extends TileMapLayer


@export var paused: bool = false
@onready var score_area: Area2D = $ScoreArea


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var pipes := get_parent()
	score_area.body_entered.connect(_on_player_score)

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

func _on_player_score(body: Node2D) -> void:
	var pipes := get_parent()
	if body is CharacterBody2D: # or `if body.name == "Player":` / `if body.is_in_group("player"):`
		print("Player cleared pipe")
		# Increment score or trigger event here
		pipes.cleared_pipe.emit()



