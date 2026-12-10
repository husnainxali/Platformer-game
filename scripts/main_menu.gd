extends Node2D
func _ready() -> void:
	pass # Replace with function body.
func _process(delta: float) -> void:
	pass
func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Platformer game/scene/game.tscn")
func _on_option_2_pressed() -> void:
	pass # Replace with function body.
func _on_exit_pressed() -> void:
	get_tree().quit()
