extends Node2D
@onready var button_manager: Control = $button_manager
@onready var options: Panel = $options


func _ready() -> void:
	button_manager.visible = true
	options.visible = false
	
func _process(delta: float) -> void:
	pass
func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Platformer game/scene/game.tscn")
func _on_option_2_pressed() -> void:
	button_manager.visible = false
	options.visible = true 


func _on_exit_pressed() -> void:
	get_tree().quit()




func _on_back_pressed() -> void:
	button_manager.visible = true
	options.visible = false
