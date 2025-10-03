extends PlayerState

func enter(_previous_state_path: String, _data := {}) -> void:
	pass

## Called by the state machine on the engine's physics update tick.
func physics_update(delta: float) -> void:
	var direction := Input.get_axis("move_left", "move_right")
	
	player.move_player(direction, delta)
	player.apply_gravity(delta)
	player.move_and_slide()
	player.buffer_jump()
	
	## Transitions
	if player.is_on_floor():
		if not direction and player.velocity.length() == 0:
			finished.emit(IDLE)
		else:
			finished.emit(WALKING)
	elif Input.is_action_just_pressed("jump") and player.coyote_jump:
		finished.emit(JUMPING)


func exit() -> void:
	pass
