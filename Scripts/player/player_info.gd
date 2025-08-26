extends Resource
class_name PlayerInfo

## Make this show up nicely in the Inspector.
@export_category("Movement")

# --- Private properties --- #
# - Movement --- #
var _base_speed := 100.0

# - Health --- #
var _max_health := 100.0
var _current_health := _max_health 

# --- Public properties --- #
@export var move_speed: float:
	get: return _base_speed * 2
@export var max_health: float:
	get: return _max_health
@export var current_health: float:
	get:return _current_health
