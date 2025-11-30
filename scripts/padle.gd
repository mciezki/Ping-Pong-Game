class_name Padle
extends CharacterBody2D


const SPEED = 300.0

var fixed_y: float

func _ready() -> void:
	fixed_y = global_position.y

func _physics_process(_delta: float) -> void:
	velocity.y = 0
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	global_position.y = fixed_y
