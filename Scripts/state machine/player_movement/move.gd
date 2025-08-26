class_name PlayerMove
extends State

@export
var fall_state: State
@export
var idle_state: State
@export
var jump_state: State
@export
var climb_state: State

func process_input(event: InputEvent) -> State:
	## Transition to climb
	if parent.on_ladder and (Input.is_action_just_pressed("move_up") or (Input.is_action_just_pressed("move_down"))):
		return climb_state
	
	## Transition to jump
	if Input.is_action_just_pressed('jump') and parent.is_on_floor():
		return jump_state
	return null

func process_physics(delta: float) -> State:
	## Handle gravity
	parent.velocity.y += gravity * delta
	
	## Handle movement
	var movement = Input.get_axis('move_left', 'move_right') * move_speed
	parent.velocity.x = move_toward(parent.velocity.x, movement, acceleration * delta)
	parent.move_and_slide()
	
	## Handle sprite flip
	if movement > 0:
		facing_right = true
	elif movement < 0:
		facing_right = false
	parent.animations.flip_h = not facing_right
	
	## Transition to idle
	if is_zero_approx(parent.velocity.x) and is_zero_approx(movement):
		return idle_state
	
	## Transition to fall
	if !parent.is_on_floor():
		return fall_state
	return null
