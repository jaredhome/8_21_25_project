extends TextureRect
class_name InventoryContainerPanel

@export var inventory: InventoryContainer
@export var slot_scene: PackedScene = preload("res://UI/Inventory/SlotButton.tscn")

@onready var _grid := %ItemSlotGrid as GridContainer

var _pending_slot: ItemSlotButton = null
var cursor_ghost: TextureRect = null

func _ready() -> void:
	## Get reference to player's inventory
	var player := MAP.get_player()
	inventory = player.inventory
	
	## Connect to MAP for signals
	MAP.inventory_changed.connect(_on_inventory_changed)
	MAP.toggle_player_inventory.connect(_on_inventory_toggled)
	
	_rebuild()
	visible = false

func _rebuild() -> void:
	## Clear out all children within the grid, if any exist
	if _grid.get_child_count() > 0:
		for child in _grid.get_children():
			child.queue_free()
			print(str(child))
	
	## For each index in the inventory container, instantiate an ItemSlotButton scene into the Grid
	## and Connect signals
	for index in inventory.slots.size():
		var slot := slot_scene.instantiate() as ItemSlotButton
		slot.slot_index = index
		slot.inventory = inventory
		
		slot.pressed.connect(_on_slot_pressed.bind(slot))
		
		_grid.add_child(slot)
		slot.refresh() # Refresh the slot so that it fills out with the correct data
	
func refresh() -> void:
	## Refresh each ItemSlotButton within the grid; called after any add/remove/move
	for child in _grid.get_children():
		(child as ItemSlotButton).refresh()

func show_cursor_ghost(texture: Texture2D) -> void:
	cursor_ghost = TextureRect.new()
	cursor_ghost.texture = texture
	cursor_ghost.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	cursor_ghost.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(cursor_ghost)

func _process(_delta: float) -> void:
	if cursor_ghost:
		cursor_ghost.global_position = get_viewport().get_mouse_position()

func _on_slot_pressed(slot: ItemSlotButton) -> void:
	# 1st Click
	print("slot pressed (container)")
	if _pending_slot == null:
		if not slot.has_item():
			return # Ignore selecting an empty source
		_select(slot)
		return
	
	# 2nd Click
	if slot == _pending_slot:
		_clear_selection() # pressed the same slot so cancel
		return
	var ok: bool = inventory.move_slot(_pending_slot.slot_index, slot.slot_index)
	_clear_selection()
	if ok:
		refresh()
	return

func _select(slot: ItemSlotButton) -> void:
	_pending_slot = slot
	show_cursor_ghost(slot._icon.texture)
func _clear_selection() -> void:
	_pending_slot = null
	if cursor_ghost:
		cursor_ghost.queue_free()
		cursor_ghost = null

## Pull fresh data from the inventory container and redraw
func _on_inventory_changed() -> void:
	refresh()
## Toggle the display to show or hide
func _on_inventory_toggled() -> void:
	if visible:
		visible = false
	else:
		visible = true
