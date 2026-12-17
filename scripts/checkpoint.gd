extends Area2D
@onready var checkpoint: Label = $checkpoint
func _ready():
	checkpoint.hide()
func _on_body_entered(body):
	checkpoint.hide()
	print("entered: ", body.name)
	if body.has_method("die"):
		CheckpointData.has_checkpoint = true
		CheckpointData.checkpoint_position = global_position
		print("Checkpoint saved!")
		checkpoint.show()
		await get_tree().create_timer(3.0).timeout
		checkpoint.hide()
