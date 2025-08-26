@icon("res://Engine/NodeIcons/inventory_icon_128x128.svg")
extends Node

@export var inventory: InventoryContainer    # assign your Inventory resource in the inspector

func _ready() -> void:
	## Register the inventory to the MAP to enable signals
	MAP.register_inventory(inventory)
func _input(event: InputEvent) -> void:
	# Press E to add item with id=1
	if event.is_action_pressed("debug_add_item_to_inventory"):  # "E" will be mapped to ui_accept in InputMap
		if inventory:
			var leftover := inventory.add_item(1, 1)
			if leftover == 0:
				print("Added 1 item (id=1) to inventory")
			else:
				print("Could not add item (no space)")
	
	# Press R to print the whole inventory
	if event.is_action_pressed("debug_print_inventory"):  # "R" will be mapped to ui_select
		if inventory:
			print("--- Inventory ---")
			var total_slots = inventory.slots.size()
			print(" --- Total slots: %d" % [total_slots])
			for i in inventory.slots.size():
				var s := inventory.slots[i]
				print("Slot %d: id=%d, count=%d" % [i, s.id, s.count])
			print("-----------------")
