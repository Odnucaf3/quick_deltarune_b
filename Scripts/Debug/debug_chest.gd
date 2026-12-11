extends Node2D
#-------------------------------------------------------------------------------
@export var item_consumable: Array[Action_Serializable]
@export var item_equip: Array[Equip_Serializable]
@export var item_key: Array[Key_Serializable]
@export var money: int
#-------------------------------------------------------------------------------
@export_category("Chest Node2D")
@export var interactable: Interactable_Script
@export var chest_node: Chest_Node
#-------------------------------------------------------------------------------
func _ready() -> void:
	Set_Chest_Starting_Animation()
	interactable.interactable_by_action = func(): Interaction()
#-------------------------------------------------------------------------------
func Set_Chest_Starting_Animation():
	var key_value: int = Get_Key_Dictionary_Value(self)
	#-------------------------------------------------------------------------------
	if(key_value == 1):
		Chest_Animation("Opened")
		interactable.collider.disabled = true
	#-------------------------------------------------------------------------------
	else:
		Chest_Animation("Closed")
		interactable.collider.disabled = false
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Interaction():
	var key_value: int = Get_Key_Dictionary_Value(self)
	#-------------------------------------------------------------------------------
	if(key_value != 1):
		singleton.game_system.Dialogue_Enter_and_Open()
		Chest_Open()
		Set_Key_Dictionary_Value(self, 1)
		interactable.collider.disabled = true
		#-------------------------------------------------------------------------------
		var _total_size = item_consumable.size() + item_equip.size() + item_key.size() + money
		#-------------------------------------------------------------------------------
		if(_total_size > 0):
			await Add_Consumable_and_Return_Text()
			await Add_Equip_and_Return_Text()
			await Add_Money_and_Return_Text()
			await Add_Key_and_Return_Text()
		#-------------------------------------------------------------------------------
		else:
			await singleton.game_system.Dialogue("* No había nada ahí dentro.")
		#-------------------------------------------------------------------------------
		await singleton.game_system.Dialogue_Close_and_Exit()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Add_Consumable_and_Return_Text():
	#-------------------------------------------------------------------------------
	if(item_consumable.size() > 0):
		var _s: String = ""
		#-------------------------------------------------------------------------------
		for _i in item_consumable.size():
			#-------------------------------------------------------------------------------
			if(item_consumable[_i].action_resource != null and item_consumable[_i].hold > 0):
				var _item_icon: String = "[img]"+item_consumable[_i].action_resource.icon.resource_path+"[/img]"
				var _item_name: String = singleton.game_system.Get_Tr_Consumable_Item_Name(item_consumable[_i].action_resource)
				var _item_hold: String = "["+str(item_consumable[_i].hold)+"]"
				_s += "* Obtuviste "+_item_icon+" "+_item_name+" "+_item_hold+"."
				_s += "\n"
				singleton.game_system.Add_ConsumableItem_to_Inventory(item_consumable[_i], item_consumable[_i].hold)
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
		_s = _s.left(-1)
		await singleton.game_system.Dialogue(_s)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Add_Equip_and_Return_Text():
	#-------------------------------------------------------------------------------
	if(item_equip.size() > 0):
		var _s: String = ""
		#-------------------------------------------------------------------------------
		for _i in item_equip.size():
			#-------------------------------------------------------------------------------
			if(item_equip[_i].equip_resource != null and item_equip[_i].stored > 0):
				var _equip_icon: String = "[img]"+item_equip[_i].equip_resource.icon.resource_path+"[/img]"
				var _equip_name: String = singleton.game_system.Get_Tr_Equip_Item_Name(item_equip[_i].equip_resource)
				var _equip_hold: String = "["+str(item_equip[_i].stored)+"]"
				_s += "* Obtuviste "+_equip_icon+" "+_equip_name+" "+_equip_hold+"."
				_s += "\n"
				singleton.game_system.Add_EquipItem_to_Inventory(item_equip[_i], item_equip[_i].stored)
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
		_s = _s.left(-1)
		await singleton.game_system.Dialogue(_s)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Add_Key_and_Return_Text():
	#-------------------------------------------------------------------------------
	if(item_key.size() > 0):
		var _s: String = ""
		#-------------------------------------------------------------------------------
		for _i in item_key.size():
			#-------------------------------------------------------------------------------
			if(item_key[_i].key_resource != null and item_key[_i].stored > 0):
				var _key_icon: String = "[img]"+item_key[_i].key_resource.icon.resource_path+"[/img]"
				var _key_name: String = singleton.game_system.Get_Tr_Key_Item_Name(item_key[_i].key_resource)
				var _key_hold: String = "["+str(item_key[_i].stored)+"]"
				_s += "* Obtuviste "+_key_icon+" "+_key_name+" "+_key_hold+"."
				_s += "\n"
				singleton.game_system.Add_KeyItem_to_Inventory(item_key[_i], item_key[_i].stored)
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
		_s = _s.left(-1)
		await singleton.game_system.Dialogue(_s)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Add_Money_and_Return_Text():
	if(money > 0):
		var _key_icon: String = "[img]"+singleton.game_system.money_inventory.key_resource.icon.resource_path+"[/img]"
		var _s: String = "* Obtuviste "+_key_icon+" $"+str(money)+"."
		singleton.game_system.money_inventory.stored += money
		await singleton.game_system.Dialogue(_s)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Chest_Open():
	Chest_Animation("Open")
	singleton.game_system.ally_character_party[0].is_moving = false
	singleton.game_system.ally_character_party[0].is_running = false
	singleton.game_system.Player_Anim_Idle_1(singleton.game_system.ally_character_party[0], Vector2(0, -1))
	singleton.Play_SFX_Chest_Open()
#-------------------------------------------------------------------------------
func Chest_Animation(_s:String):
	singleton.game_system.AnimationTree_StateMachine_Set(chest_node.animation_tree, "", _s)
#-------------------------------------------------------------------------------
func Get_Key_Dictionary_Value(_node:Node) -> int:
	var _key: String = _node.get_path()
	var _value: int = singleton.currentSaveData_Json.get(_key, -1)
	return _value
#-------------------------------------------------------------------------------
func Set_Key_Dictionary_Value(_node:Node, _value: int):
	var _key: String = _node.get_path()
	singleton.currentSaveData_Json.set(_key, _value)
#-------------------------------------------------------------------------------
