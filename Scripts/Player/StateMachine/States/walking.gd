extends PlayerState

func enter(_previous_state_path: String, _data := {}) -> void:
	pass

## Called by the state machine on the engine's physics update tick.
func physics_update(delta: float) -> void:
	var direction := Input.get_axis("move_left", "move_right")
	var was_on_floor = player.is_on_floor()
	
	player.move_player(direction, delta)
	player.apply_gravity(delta)
	player.move_and_slide()
	
	## Transitions
	if not player.is_on_floor():
		player.enable_coyote_jump(was_on_floor)
		finished.emit(FALLING)
	elif Input.is_action_just_pressed("jump") || player.buffered_jump:
		finished.emit(JUMPING)
	elif direction:
		pass

func exit() -> void:
	pass
