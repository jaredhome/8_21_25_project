extends Button
class_name ItemSlotButton

@export var slot_index: int
@export var inventory: InventoryContainer

@onready var _icon := %Icon as TextureRect
@onready var _count := %Count as Label

## Must register to MAP for signal to be seen
func _ready() -> void:
	pressed.connect(_on_pressed)
	#MAP.register_slot(self)

func _init() -> void:
	custom_minimum_size = Vector2(32, 32)

func has_item() -> bool:
	var slot = inventory.slots[slot_index]
	if inventory == null: return false
	if slot_index < 0 or slot_index >= inventory.slots.size():
		return false
	if slot.id < 0 or slot.count <= 0:
		return false
	return true

func refresh() -> void:
	## Empty slot if index is out of range
	if not has_item():
		_icon.texture = null
		_count.text = ""
		return
	
	## Get reference to the slot in the container
	var slot = inventory.slots[slot_index]
	
	## Empty slot if index in container is empty (id is -1 or count is 0)
	if slot.id < 0 or slot.count <= 0:
		_icon.texture = null
		_count.text = ""
		return
		
	## Get item info from ItemDB
	var item_reference := ItemDB.get_item_by_id(slot.id)
	_icon.texture = item_reference.icon # Set the icon
	if slot.count > 1:
		_count.text = str(slot.count) # Set the count
	else:
		_count.text = "" # If item has a count of only 1, don't show stack text
	tooltip_text = item_reference.description # Set the tooltip

func _on_pressed() -> void:
	print("Button pressed!")
