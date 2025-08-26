extends CharacterBody2D
class_name Enemy

@onready var target_area := %TargetArea
@onready var target_indicator := %TargetIndicator

var gravity: int = ProjectSettings.get_setting("physics/2d/default_gravity")

signal target_selected

func _physics_process(delta) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
	move_and_slide()

func refresh_indicator() -> void:
	var map_target = MAP.get_target()
	if map_target and map_target == self:
		target_indicator.visible = true
	else:
		target_indicator.visible = false

func _ready() -> void:
	refresh_indicator()
	
	## Register enemy to MAP
	MAP.register_enemy(self)
	## Register MAP signals
	MAP.target_changed.connect(_on_map_target_changed)

func _on_map_target_changed() -> void:
	refresh_indicator()

func _on_target_area_mouse_entered() -> void:
	print("target area entered")

func _on_target_area_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		MAP.set_target(self)
		if MAP.get_target() == self:
			refresh_indicator()
			var map_target = MAP.get_target()
			print(map_target.name)
			print("target set to self")
		target_selected.emit()
