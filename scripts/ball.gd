extends RigidBody2D
@onready var hitSfx: AudioStreamPlayer2D = $AudioStreamPlayer2D

var negation := -1
var should_bounce = false

func _process(_delta: float) -> void:
	if position.y < 0:
		Main.finish_game(true)
	elif position.y > get_viewport_rect().size.y:
		Main.finish_game(false)

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:	
	if should_bounce:
	
		var velocity = state.linear_velocity
		velocity.y = 200.0 * negation
		
		state.linear_velocity = velocity
		
		should_bounce = false

func _on_body_entered(body: Node) -> void:
	if body is Padle:
		hitSfx.play(0)
		gravity_scale = -abs(gravity_scale)
		negation = -1
	elif body is Enemy:
		hitSfx.play(0)
		gravity_scale = abs(gravity_scale)
		negation = 1
	should_bounce = true
