extends Node

## Dictory where Item resources are located
@export_dir var items_dir: String = "res://Resources/Items"

var items: Dictionary[int, Item] = {} # id -> Item

func _ready() -> void:
	_load_items()

func _load_items() -> void:
	items.clear()
	var dir := DirAccess.open(items_dir)
	if dir == null:
		push_error("[ItemDB] Could not open items directory: %s" % items_dir)
		return
	
	dir.list_dir_begin()
	while true:
		var file_name := dir.get_next()
		if file_name == "": break
		if file_name.begins_with("."): continue
		
		var file_path := items_dir.path_join(file_name)
		if dir.current_is_dir():
			continue
		if file_name.ends_with(".tres") or file_name.ends_with(".res"):
			var res := load(file_path)
			if res is Item:
				if items.has(res.id):
					push_warning("[ItemDB] Duplicate item id %d (%s ignored)" % [res.id, file_path])
					continue
				items[res.id] = res
	dir.list_dir_end()
	print("[ItemDB] Loaded %d items" % items.size())

# --- Simple API --- #
func get_item_by_id(id: int) -> Item:
	return items.get(id, null)
