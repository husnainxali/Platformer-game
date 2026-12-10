extends TextureRect
func _ready() -> void:
	for i  in get_child_count():
		get_child(i).visible = i < CheckpointData.player_lives
