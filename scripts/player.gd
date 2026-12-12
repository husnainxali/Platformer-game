extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var dies_2: AnimationPlayer = $dies2
@onready var jump: AudioStreamPlayer2D = $jump


const SPEED = 120.0
const JUMP_VELOCITY = -300.0

var is_dead := false


func _ready() -> void:
	if CheckpointData.has_checkpoint:
		global_position = CheckpointData.checkpoint_position


func die() -> void:
	if is_dead:
		return
	is_dead = true
	CheckpointData.loose_life()
	velocity.x = 0
	animated_sprite_2d.play("die")
	dies_2.play("diesfx")
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if is_dead:
		velocity.x = 0
		move_and_slide()
		return

	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump.play()

	var direction := Input.get_axis("move_left", "move_right")

	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func _on_animated_sprite_2d_ready() -> void:
	pass 
