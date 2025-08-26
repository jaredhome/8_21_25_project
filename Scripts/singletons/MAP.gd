## --- Message Access Point (MAP) ------------------------------------------ ##
## A global signal hub that centralizes communication between game systems.
## 
## Instead of nodes calling each other directly, they connect to signals here.
## This keeps dependencies loose and avoids circular references.
##
## Additionally, there are some direct reference points here, such as the
## "get_player()" function that returns a reference to the Player node.
##
## Example usage:
##   MAP.inventory_changed.emit()
##   MAP.player_died.connect(_on_player_died)
## ------------------------------------------------------------------------- ##
extends Node

## -- Global Inputs -- ##
signal toggle_player_inventory

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("toggle_inventory"):
		toggle_player_inventory.emit()

## -- Node References -- ##
var player: Player = null
func set_player(player_reference: Player) -> void:
	player = player_reference
func get_player() -> Player:
	return player

var target: Enemy = null
func set_target(target_reference: Enemy) -> void:
	target = target_reference
func get_target() -> Enemy:
	return target
func clear_target() -> void:
	target = null

## --- INVENTORY RELAY --- ##
# Signals
signal inventory_changed
# Array that holds all registered inventories in the game (player, chest, etc.)
var _registered_inventories: Array[InventoryContainer] = []
# Adds inventory to the registered inventories array
func register_inventory(inventory: InventoryContainer) -> void:
	# Connects once and keeps a reference so we can clean up later
	if inventory and not _registered_inventories.has(inventory):
		_registered_inventories.append(inventory)
		# When a container says it changed, MAP re-emits a global ping
		inventory.inventory_changed.connect(_on_inventory_changed)
		print("Connected an inventory to 'registered inventories'")
# Removes inventory from the registered inventories array
func unregister_inventory(inventory: InventoryContainer) -> void:
	if inventory and _registered_inventories.has(inventory):
		_registered_inventories.erase(inventory)
		if inventory.inventory_changed.is_connected(_on_inventory_changed):
			inventory.inventory_changed.disconnect(_on_inventory_changed)
func _on_inventory_changed() -> void:
	# Re-emit a simple global signal
	inventory_changed.emit()

## -- Enemy Registry -- ##
signal target_changed
var _registered_enemy: Array[Enemy] = []
func register_enemy(enemy: Enemy) -> void:
	if enemy and not _registered_enemy.has(enemy):
		_registered_enemy.append(enemy)
		# Add signals here
		enemy.target_selected.connect(_on_target_selected)
		print("Connected an enemy to 'registered enemies'")
func unregister_enemy(enemy: Enemy) -> void:
	if enemy and _registered_enemy.has(enemy):
		_registered_enemy.erase(enemy)
		#if enemy.inventory_changed.is_connected(_on_inventory_changed):
			#enemy.inventory_changed.disconnect(_on_inventory_changed)
func _on_target_selected() -> void:
	# Refresh all target selections with a global signal emission
	target_changed.emit()
	
