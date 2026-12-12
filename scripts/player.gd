extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var dies_2: AnimationPlayer = $dies2
@onready var jump: AudioStreamPlayer2D = $jump


const SPEED = 120.0
const JUMP_VELOCITY = -300.0

var was_on_floor = true
var is_dead := false
var ACCEL = 1300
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
		on_land(Vector2(.65,1.25))
		jump.play()

	var direction := Input.get_axis("move_left", "move_right")

	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, direction * SPEED,ACCEL* delta)

	move_and_slide()
	if is_on_floor() and not was_on_floor:
		on_land(Vector2(1,1))
	was_on_floor = is_on_floor()
func on_land(target : Vector2):
	animated_sprite_2d.scale = Vector2(1,1)
	var t = create_tween()
	t.tween_property(animated_sprite_2d,"scale",Vector2.ONE,0.12)
	t.tween_property(animated_sprite_2d,"scale",target,0.8)
func _on_animated_sprite_2d_ready() -> void:
	pass 
