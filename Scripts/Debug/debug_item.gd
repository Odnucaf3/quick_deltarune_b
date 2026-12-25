extends Node2D
#-------------------------------------------------------------------------------
@export var root_room: Room_Script
@export var interactable: Interactable_Script
#-------------------------------------------------------------------------------
func _ready() -> void:
	interactable.interactable_by_action = func(): Interaction()
#-------------------------------------------------------------------------------
func Interaction():
	singleton.game_system.Dialogue_Enter_and_Open()
	#-------------------------------------------------------------------------------
	var _text: String = (tr("dynamic_text_test")).format({
		actor = singleton.game_system.Get_Tr_Character_Name(singleton.game_system.ally_fighter_party[0].character_node.character_resource),
		objeto = tr("text_consumable_items"),
		mapa = root_room.name
	})
	#-------------------------------------------------------------------------------
	await singleton.game_system.Dialogue(_text)
	#-------------------------------------------------------------------------------
	await singleton.game_system.Dialogue_Close_and_Exit()
#-------------------------------------------------------------------------------
