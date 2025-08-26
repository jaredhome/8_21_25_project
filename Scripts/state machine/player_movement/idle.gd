class_name PlayerIdle
extends State

@export
var fall_state: State
@export
var jump_state: State
@export
var move_state: State
@export
var climb_state: State

func enter() -> void:
	super()
	parent.velocity.x = 0

func process_input(event: InputEvent) -> State:
	## Transition to climb
	if parent.on_ladder and (Input.is_action_just_pressed("move_up") or (Input.is_action_just_pressed("move_down"))):
		return climb_state
		
	## Transition to jump
	if Input.is_action_just_pressed('jump') and parent.is_on_floor():
		return jump_state
	
	## Transition to move
	if Input.is_action_pressed('move_left') or Input.is_action_pressed('move_right'):
		return move_state
	
	return null

func process_physics(delta: float) -> State:
	parent.velocity.y += gravity * delta
	parent.move_and_slide()
	
	if !parent.is_on_floor():
		return fall_state
	return null
