extends Node2D
class_name SaveSpot_Node
#-------------------------------------------------------------------------------
@export var interactable: Interactable_Script
@export var offset: Node2D
#-------------------------------------------------------------------------------
func _ready() -> void:
	interactable.interactable_by_action = func(): Interaction()
#-------------------------------------------------------------------------------
func Interaction():
	singleton.game_system.Dialogue_Enter_and_Open()
	await singleton.game_system.Dialogue("* Juego guardado.")
	singleton.game_system.dialogue_menu.hide()
	await singleton.game_system.Save_1_Menu_Set(self)
#-------------------------------------------------------------------------------
