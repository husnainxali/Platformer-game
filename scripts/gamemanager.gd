extends Node

@onready var score_label: Label = %ScoreLabel

var score = 0


func _ready() -> void:
	update_label()


func add_point():
	score += 1
	print(score)
	update_label()


func update_label():
	score_label.text = ": " + str(score)
	print(score)
