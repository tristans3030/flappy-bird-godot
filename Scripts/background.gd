extends Node2D

# Background variables
@export var scroll_speed: float = 100

# Get nodes
@onready var parallax2D: Parallax2D = $Background

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	parallax2D.autoscroll = Vector2.ZERO


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_scroll() -> void:
	parallax2D.autoscroll = Vector2(scroll_speed * -1, 0)
	
