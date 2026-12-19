extends Node2D
class_name Warp_Node
#-------------------------------------------------------------------------------
@export var room_name: String
@export var savespot_path: String
@export var direction: Vector2 = Vector2(0, 1)
#-------------------------------------------------------------------------------
@export var area2d: Area2D
@export var offset: Marker2D
#-------------------------------------------------------------------------------
func _ready() -> void:
	var _interaction: Callable = func(_body:Node2D): Interaction(_body)
	#-------------------------------------------------------------------------------
	area2d.body_entered.connect(_interaction)
#-------------------------------------------------------------------------------
func Interaction(_body:Node2D):
	singleton.game_system.Warp_from_One_Room_to_Another(room_name, savespot_path, direction)
#-------------------------------------------------------------------------------
