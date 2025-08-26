# HUD.gd (on the CanvasLayer or Control that holds the bar)
extends ProgressBar

@export var player: Player

func _physics_process(_delta: float) -> void:
	if player == null: return

	# Round to nearest whole number and clamp to [-200, 200]
	var vx_rounded: int = roundi(player.velocity.x)    # use roundi for integer rounding in Godot 4
	vx_rounded = clampi(vx_rounded, -200, 200)

	self.value = vx_rounded
