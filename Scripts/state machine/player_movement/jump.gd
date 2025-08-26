class_name PlayerJump
extends State

@export
var fall_state: State
@export
var idle_state: State
@export
var move_state: State
@export
var climb_state: State

@export
var jump_force: float = 900.0

@export 
var airtime_acceleration: float = 0.4

func enter() -> void:
	super()
	parent.velocity.y = -jump_force

func process_input(event: InputEvent) -> State:
	## Transition to climb
	if parent.on_ladder and (Input.is_action_just_pressed("move_up") or (Input.is_action_just_pressed("move_down"))):
		return climb_state
	return null

func process_physics(delta: float) -> State:
	## Handle gravity
	parent.velocity.y += gravity * delta
	
	## Handle movement
	var movement = Input.get_axis('move_left', 'move_right') * move_speed
	parent.velocity.x = move_toward(parent.velocity.x, movement, (acceleration * airtime_acceleration) * delta)
	parent.move_and_slide()
	
	## Handle sprite flip
	#if movement > 0:
		#facing_right = true
	#elif movement < 0:
		#facing_right = false
	#parent.animations.flip_h = not facing_right
	
	## Transition to fall
	if parent.velocity.y > 0:
		return fall_state
	
	## Transition to move or idle
	if parent.is_on_floor():
		if movement != 0:
			return move_state
		return idle_state
		
	return null
