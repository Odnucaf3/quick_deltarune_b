extends Node2D
class_name SaveSpot_Node
#-------------------------------------------------------------------------------
@export var interactable: Interactable_Script
@export var offset: Node2D
@export var animation_tree: AnimationTree
#-------------------------------------------------------------------------------
func _ready() -> void:
	interactable.interactable_by_action = func(): Interaction()
	#-------------------------------------------------------------------------------
	if(Was_Ignited()):
		Anim_Opened()
	#-------------------------------------------------------------------------------
	else:
		Anim_Closed()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Was_Ignited() -> bool:
	var _dictionary: Dictionary = singleton.game_system.save_spot_dictionary
	var _key: String = singleton.game_system.Get_Current_Room_Node_Id(self)
	#-------------------------------------------------------------------------------
	return _dictionary.has(_key)
#-------------------------------------------------------------------------------
func Interaction():
	#-------------------------------------------------------------------------------
	if(Was_Ignited()):
		Anim_Fire()
	#-------------------------------------------------------------------------------
	else:
		Anim_Opened()
		Anim_Fire()
	#-------------------------------------------------------------------------------
	singleton.game_system.Dialogue_Enter_and_Open()
	await singleton.game_system.Dialogue("* Esta hoguera te llena de Determinación.")
	singleton.game_system.dialogue_menu.hide()
	await singleton.game_system.Save_1_Menu_Set(self)
#-------------------------------------------------------------------------------
func Anim_Closed():
	singleton.game_system.AnimationTree_StateMachine_Set(animation_tree, "base_StateMachine/", "Closed")
	singleton.game_system.AnimationTree_StateMachine_Set(animation_tree, "override_StateMachine/", "Closed")
#-------------------------------------------------------------------------------
func Anim_Fire():
	singleton.game_system.AnimationTree_OneShot_Set(animation_tree, "override2_OneShot/", true)
#-------------------------------------------------------------------------------
func Anim_Opened():
	singleton.game_system.AnimationTree_StateMachine_Set(animation_tree, "base_StateMachine/", "Opened")
	singleton.game_system.AnimationTree_StateMachine_Set(animation_tree, "override_StateMachine/", "Opened")
#-------------------------------------------------------------------------------
