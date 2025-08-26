extends CharacterBody2D
class_name Player

@onready var animations = $animations
@onready var state_machine = $state_machine

@export var inventory: InventoryContainer
@export var info: PlayerInfo

var on_ladder := false

func _ready() -> void:
	## Register player to MAP for reference
	MAP.set_player(self)
	
	## Init the state machine, passing reference of the player to the states
	## so that they can move and react accordingly
	state_machine.init(self)
	
	## Set the player inventory which should be attached to the Inventory child node
	inventory = $Inventory.inventory

func _unhandled_input(event: InputEvent) -> void:
	state_machine.process_input(event)

func _physics_process(delta: float) -> void:
	state_machine.process_physics(delta)

func _process(delta: float) -> void:
	state_machine.process_frame(delta)

func _on_detector_body_entered(body: Node2D) -> void:
	on_ladder = true
	print_debug("true")

func _on_detector_body_exited(body: Node2D) -> void:
	on_ladder = false
	print_debug("false")
