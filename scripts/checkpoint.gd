extends Area2D

func _on_body_entered(body):
	print("Something entered: ", body.name)
	if body.has_method("die"):
		CheckpointData.has_checkpoint = true
		CheckpointData.checkpoint_position = global_position
		print("Checkpoint saved!")
