extends Node2D
#-------------------------------------------------------------------------------
@export var character_node: Character_Node
@export var interactable: Interactable_Script
@export var fighter_array: Array[Fighter_Node]
#-------------------------------------------------------------------------------
func _ready() -> void:
	singleton.game_system.Player_Anim_Walk_1(character_node, Vector2(0, 1))
	Set_Enemy(interactable, character_node, fighter_array)
#-------------------------------------------------------------------------------
func Set_Enemy(_imteractable_script:Interactable_Script, _character_node: Character_Node, _array_fighter_array:Array[Fighter_Node]):
	singleton.game_system.Set_Party_Equip_at_the_Start(_array_fighter_array)
	_imteractable_script.interactable_by_action = func(): Interaction(_character_node, _array_fighter_array)
#-------------------------------------------------------------------------------
func Interaction(_character_node: Character_Node, _array_fighter_array:Array[Fighter_Node]):
	var _character_resource: Character_Resource = _character_node.character_resource
	var _player_1_character_resource: Character_Resource = singleton.game_system.ally_character_party[0].character_resource
	#-------------------------------------------------------------------------------
	singleton.game_system.Dialogue_Enter_and_Open()
	#-------------------------------------------------------------------------------
	await singleton.game_system.Dialogue_with_Face_with_Options(_character_resource, "* Hola Che. Vamos a pelear!", ["Pelear", "Irse"])
	#-------------------------------------------------------------------------------
	match(singleton.game_system.dialogue_option_index):
		0:
			#-------------------------------------------------------------------------------
			await singleton.game_system.Dialogue_with_Face(_player_1_character_resource, "* Quiero Pelear.")
			await singleton.game_system.Dialogue_with_Face(_character_resource, "* Ok, vamos a pelear.")
			#-------------------------------------------------------------------------------
			await singleton.game_system.Dialogue_Close()
			var _callable: Callable = func(): await SpellCard()
			#var _callable: Callable = SpellCard
			await singleton.game_system.Generic_Battle(_array_fighter_array, _callable)
		#-------------------------------------------------------------------------------
		1:
			#-------------------------------------------------------------------------------
			await singleton.game_system.Dialogue_with_Face(_player_1_character_resource, "* No.")
			await singleton.game_system.Dialogue_with_Face(_character_resource, "* No? Ok, para la próxima.")
			await singleton.game_system.Dialogue_Close_and_Exit()
		#-------------------------------------------------------------------------------
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func SpellCard():
	var _spellcard: Callable = func(): singleton.game_system.SpellCard()
	await singleton.game_system.Do_Enemy_Actions(_spellcard, 5)
	#-------------------------------------------------------------------------------
	while(singleton.game_system.myBATTLE_STATE == Game_System.BATTLE_STATE.STILL_FIGHTING):
		await singleton.game_system.Do_Ally_Actions("* The Battle Continue. Turn "+str(singleton.game_system.turn_counter)+".")
		await singleton.game_system.Do_Enemy_Actions(_spellcard, 5)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
