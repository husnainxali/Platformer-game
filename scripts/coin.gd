extends Area2D
@onready var gamemanager: Node = %Gamemanager


func _on_body_entered(body: Node2D):
	gamemanager.add_point()
	queue_free()
