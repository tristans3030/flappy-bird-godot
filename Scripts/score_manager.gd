extends Node

const SAVE_PATH := "user://save_data.cfg"

var score: int = 0
var high_score: int = 0

func _ready() -> void:
	load_high_score()

func reset_score() -> void:
	score = 0

func add_point(points: int = 1) -> void:
	score += points
	if score > high_score:
		high_score = score
		save_high_score()

func save_high_score() -> void:
	var config := ConfigFile.new()
	config.set_value("game", "high_score", high_score)
	config.save(SAVE_PATH)

func load_high_score() -> void:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) == OK:
		high_score = config.get_value("game", "high_score", 0)