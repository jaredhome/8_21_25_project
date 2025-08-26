class_name PlayerClimb
extends State

@export
var jump_state: State

func enter() -> void:
	super()
	parent.velocity.x = 0
	parent.velocity.y = 0

func process_input(event: InputEvent) -> State:
	if Input.is_action_just_pressed('jump'):
		return jump_state
	return null

func process_physics(delta: float) -> State:
	## Handle movement
	var movement = Input.get_axis('move_up', 'move_down') * move_speed
	parent.velocity.y = move_toward(parent.velocity.y, movement, acceleration * delta)
	parent.move_and_slide()
	
	## Handle animation
	if movement != 0:
		if not parent.animations.is_playing():
			if movement > 0:
				parent.animations.play(animation_name)
				var next_frame = (parent.animations.frame + 1) % parent.animations.sprite_frames.get_frame_count(animation_name)
				parent.animations.frame = next_frame
			if movement < 0:
				parent.animations.play_backwards(animation_name)
				var next_frame = (parent.animations.frame - 1) % parent.animations.sprite_frames.get_frame_count(animation_name)
				parent.animations.frame = next_frame
	else:
		# Freeze animation at current frame
		parent.animations.pause()
	
	return null
