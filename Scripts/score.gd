extends CanvasLayer

@onready var score_label = $Control/MarginContainer/VBoxContainer/Score
@onready var hi_score_label = $"Control/MarginContainer/VBoxContainer/High Score"

@export var score: int
@export var high_score: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func set_score(input_score: int) -> void:
	score_label.text = "Score: " + str(input_score)
	score = input_score

func set_high_score(input_score: int) -> void:
	hi_score_label.text = "Hi: " + str(input_score)
	high_score = input_score
