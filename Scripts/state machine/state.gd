class_name State
extends Node

@export
var animation_name: String
@export
var move_speed: float = 200
@export
var acceleration: float = 4000.0
@export
var deceleration: float = 5000.0

var facing_right: bool # default

## Consistent gravity in each state
var gravity: int = ProjectSettings.get_setting("physics/2d/default_gravity")

## Hold a reference to the parent so that it can be controlled by the state
var parent: Player

func enter() -> void:
	parent.animations.play(animation_name)

func exit() -> void:
	pass

func process_input(event: InputEvent) -> State:
	return null

func process_frame(delta: float) -> State:
	return null

func process_physics(delta: float) -> State:
	return null
