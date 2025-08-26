extends Resource
class_name Item

@export var id: int
@export var name: String = ""
@export var type: String
@export var icon: Texture2D
@export var is_stackable: bool
@export var max_stack: int
@export_multiline var description := ""
