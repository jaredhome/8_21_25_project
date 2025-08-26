extends Label

@export var state_machine: Node
@export var player: Player

func _process(_delta: float) -> void:
	if state_machine:
		text = str(state_machine.current_state.name)
	else:
		text = "No state"
