extends Control
@onready var pause_menu: Control = $"."
@onready var setting_panel: Panel = $settingPanel

func _ready() -> void:
	$AnimationPlayer.play("RESET")
	pause_menu.hide()
	setting_panel.hide()
func resume():
	get_tree().paused = false
	$AnimationPlayer.play_backwards("blur")
func pause():
	get_tree().paused = true
	$AnimationPlayer.play("blur")

func exit():
	if Input.is_action_just_pressed("exit") and get_tree().paused == false:
		pause()
		pause_menu.show()
	elif Input.is_action_just_pressed("exit") and get_tree().paused == true:
		resume()

func _on_resume_pressed() -> void:
	resume()


func _on_restart_pressed() -> void:
	CheckpointData.reset()
	resume()
	get_tree().reload_current_scene()


func _on_exit_pressed() -> void:
	get_tree().quit()

func _process(delta: float) -> void:
	exit()


func _on_settings_pressed() -> void:
	setting_panel.show()


func _on_go_back_pressed() -> void:
	setting_panel.hide()


func _on_sfxsound_value_changed(value: float) -> void:
	pass # Replace with function body.
