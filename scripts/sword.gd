extends Area2D
@onready var sword: Label = $sword

func _ready():
	sword.hide()
	
func _on_body_entered(_body) :
	print("sword found ")
	sword.show()
