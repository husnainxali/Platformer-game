extends Area2D
@onready var gamemanager: Node = %Gamemanager
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _on_body_entered(body: Node2D):
	gamemanager.add_point()
	animation_player.play("coinanim")
