extends CharacterBody2D
class_name Player

@export_group("Movement")
## Max speed of player during Walking State
@export var move_speed := 300.0
## Rate of going to 'Move_Speed', decrease for a sluggish feeling
@export var acceleration := 3000.0
## Jump Power, higher the value, the stronger the jump
@export var jump_velocity := -700.0
## Maximum fall speed
@export var terminal_velocity := 1000.0

@export_group("Grace Timers")
@export var jump_buffer_time := 0.1
@export var coyote_time_time := 0.1

## Grace Timers
@onready var jump_buffer_timer := $GraceTimers/JumpBuffer
@onready var coyote_time_timer:= $GraceTimers/CoyoteTime

## Debug HUD components
@onready var state_value_label := $UI/DebugHUD/HBoxContainer/VBoxContainer2/StateValueLabel
@onready var velocity_x_value_label := $UI/DebugHUD/HBoxContainer/VBoxContainer2/XVelocityValueLabel
@onready var velocity_y_value_label := $UI/DebugHUD/HBoxContainer/VBoxContainer2/YVelocityValueLabel

@onready var fsm := $StateMachine

var buffered_jump := false
var coyote_jump := false


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta


func _process(_delta: float) -> void:
	_update_debug_hud()


func move_player(direction, delta):
	velocity.x = move_toward(velocity.x, direction * move_speed, acceleration * delta)


func apply_gravity(delta):
	velocity += get_gravity() * delta
	
	## Clamps player fall speed
	velocity.y = min(velocity.y, terminal_velocity)


func buffer_jump():
	if Input.is_action_just_pressed("jump"):
		buffered_jump = true
		jump_buffer_timer.start(jump_buffer_time)


func enable_coyote_jump(just_left_ground):
	if just_left_ground and velocity.y >= 0:
		coyote_jump = true
		coyote_time_timer.start(coyote_time_time)


func _update_debug_hud():
	state_value_label.text = fsm.state.name
	velocity_x_value_label.text = str(velocity.x)
	velocity_y_value_label.text = str(velocity.y)


func _on_jump_buffer_timeout() -> void:
	buffered_jump = false


func _on_coyote_time_timeout() -> void:
	coyote_jump = false
