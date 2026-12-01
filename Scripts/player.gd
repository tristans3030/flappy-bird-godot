extends CharacterBody2D

@onready var animated_sprite = $AnimatedSprite2D

# Physics Variables
@export var gravity: float = 980.0
@export var flap_velocity: float = -320.0
@export var max_fall_speed: float = 550.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if animated_sprite:
		animated_sprite.play("Idle") # Plays the Idle animation on start


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	velocity.y = min(velocity.y + gravity * delta, max_fall_speed) # Apply downward gravity

	if Input.is_action_just_pressed("Flap"): # If Flap event called
		velocity.y = flap_velocity # Make bird flap

	rotation = clamp(velocity.y / max_fall_speed, -0.4, 1.1)

	move_and_slide()
