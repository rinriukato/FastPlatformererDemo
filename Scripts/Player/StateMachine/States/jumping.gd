extends PlayerState

func enter(_previous_state_path: String, _data := {}) -> void:
	player.velocity.y = player.jump_velocity
	player.buffered_jump = false
	
	pass

## Called by the state machine on the engine's physics update tick.
func physics_update(delta: float) -> void:
	var direction := Input.get_axis("move_left", "move_right")
	
	player.move_player(direction, delta)
	player.apply_gravity(delta)
	player.move_and_slide()

	## Transitions
	## NOTE: Up direction in 2D is negative y.
	if player.velocity.y >= 0 and not player.is_on_floor():
		finished.emit(FALLING)


func exit() -> void:
	pass
