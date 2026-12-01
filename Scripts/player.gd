extends CharacterBody2D

@onready var animated_sprite = $AnimatedSprite2D

signal died
signal start_game

# Bird Variables
@export var is_dead: bool = false
@export var physics: bool = false # Will freeze bird physics when false

var first_flap: bool = true

# Physics Variables
@export var gravity: float = 980.0
@export var flap_velocity: float = -320.0
@export var max_fall_speed: float = 550.0

# Boundaries Variables
@export var top_limit: float = 16.0
@export var bottom_limit: float = 464.0



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if animated_sprite:
		animated_sprite.play("Idle") # Plays the Idle animation on start


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	# Bird flap input
	if Input.is_action_just_pressed("Flap"): # If Flap event called
		physics = true
		velocity.y = flap_velocity # Make bird flap

		if first_flap:
			first_flap = false
			start_game.emit()

	# Physics
	if physics:
		if is_dead:
			velocity.y = min(velocity.y + gravity * delta, max_fall_speed)
			move_and_slide()
			return

		velocity.y = min(velocity.y + gravity * delta, max_fall_speed) # Apply downward gravity

		

		rotation = clamp(velocity.y / max_fall_speed, -0.4, 1.1)

		move_and_slide()

	# Prevent going to high
	if global_position.y < top_limit: # If the bird is higher than the limit,
		global_position.y = top_limit # Set their position to the limit
		if velocity.y < 0.0: # If the bird's y velocity is less than 0,
			velocity.y = 0.0 # Set it to 0

	if global_position.y >= bottom_limit:
		global_position.y = bottom_limit
		die()

func die() -> void:
	if is_dead:
		return
	is_dead = true
	velocity = Vector2.ZERO
	if animated_sprite:
		animated_sprite.stop()
	died.emit()
	
