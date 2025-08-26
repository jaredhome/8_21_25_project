extends Resource
class_name InventoryContainer

# --- SIGNALS --- #
signal inventory_changed

@export var size: int = 10 # total slots

var slots: Array[InventorySlot] = [] # fixed-length array of InventorySlot

func _init() -> void:
	# create empty slots equal to the size of the container
	for i in size:
		slots.append(InventorySlot.new())

# --- Basic API --- #
## Returns true or false if the index exists within the container
func is_valid_index(index: int) -> bool:
	return index >= 0 and index < slots.size()

## Returns reference to specific container slot by index
func get_slot_by_index(index: int) -> InventorySlot:
	assert(is_valid_index(index))
	return slots[index]

## Returns reference the first empty slot in the container
func get_first_empty_slot() -> int:
	for index in slots.size():
		var slot := slots[index]
		if slot.id == -1 or slot.count <= 0:
			return index
	return -1

## Returns the index of a specific item id (if it exists in container)
func get_first_index_of(id: int) -> int:
	for index in slots.size():
		if slots[index].id == id and slots[index].count > 0:
			return index
	return -1

## Get total count of specific item id throughout container (if it exists)
func get_total_of(id: int) -> int:
	var total := 0
	for slot in slots:
		if slot.id == id and slot.count > 0:
			total += slot.count
	return total
	
# ----------------------- #
# --- Core Operations --- #
# ----------------------- #
## Attempt to add 'amount' of items of type 'id' into the container
## Returns how many items could NOT be added
func add_item(id: int, amount: int) -> int:
	var remaining := amount
	while remaining > 0:
		var index := get_first_empty_slot()
		if index == -1: # if no empty slots
			break
		var slot := slots[index]
		slot.id = id
		slot.count = 1
		remaining -= 1
	inventory_changed.emit()
	return remaining

## Attempt to remove 'amount' of items of type 'id' from the container
## Returns how many items could NOT be removed
func remove_item(id: int, amount: int) -> int:
	var remaining := amount
	for slot in slots:
		if remaining <= 0:
			break
		if slot.id == id and slot.count > 0:
			var take: int = min(slot.count, remaining)
			slot.count -= take
			remaining -= take
			if slot.count <= 0:
				slot.id = -1
				slot.count = 0
	inventory_changed.emit()
	return remaining

## Swaps the contents of two slots
func move_slot(from_index: int, to_index: int) -> bool:
	# If inputted indexes are invalid, or are the same: abort operation
	if not (is_valid_index(from_index) and is_valid_index(to_index)): return false
	if from_index == to_index: false
	
	# Get references to slots by index
	var from_slot := slots[from_index]
	var to_slot := slots[to_index]
	
	# Create temporary values for the "receiving" slot
	var temp_id := to_slot.id
	var temp_count := to_slot.count
	
	# Override "receiving" slot with value of first slot
	to_slot.id = from_slot.id
	to_slot.count = from_slot.count
	
	# Override first slot with temp values
	from_slot.id = temp_id
	from_slot.count = temp_count
	
	return true
	
	
	
	
