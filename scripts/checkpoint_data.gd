extends Node

var has_checkpoint := false
var checkpoint_position := Vector2.ZERO
var player_lives = 3

func loose_life():
	player_lives -= 1
	if player_lives <= 0:
		reset()
		
	
func reset():
	has_checkpoint = false
	checkpoint_position = Vector2.ZERO
	player_lives = 3
