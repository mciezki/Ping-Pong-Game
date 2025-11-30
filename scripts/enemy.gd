class_name Enemy
extends CharacterBody2D

@export var ball: RigidBody2D
@export var speed: float = 150.0
@export var reaction_deadzone: float = 10.0

func _physics_process(_delta: float) -> void:
	if not ball:
		return
		
	var distance_x = ball.global_position.x - global_position.x
	
	if abs(distance_x) > reaction_deadzone:
		if distance_x > 200:
			velocity.x = speed
		else:
			velocity.x = -speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	
	move_and_slide()
	
	global_position.y = 0
