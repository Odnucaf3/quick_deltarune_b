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
	singleton.game_system.save_menu.show()
	#-------------------------------------------------------------------------------
	var _selected: Callable = func(): singleton.Common_Selected()
	var _confim_sumbit: Callable = func(): Save_Menu_Yes_Button()
	var _saved_sumbit: Callable = func(): Save_Menu_Saved_Button()
	var _back_sumbit: Callable = func(): Save_Menu_No_Button()
	singleton.Set_Button(singleton.game_system.save_menu_confirm_button, _selected, _confim_sumbit)
	singleton.Set_Button(singleton.game_system.save_menu_saved_button, _selected, _saved_sumbit)
	singleton.Set_Button(singleton.game_system.save_menu_back_button, _selected, _back_sumbit)
	singleton.game_system.main_canvas_layer.nothing_cancel = func(): pass
	#-------------------------------------------------------------------------------
	singleton.game_system.save_menu_confirm_button.show()
	singleton.game_system.save_menu_teleport_button.show()
	singleton.game_system.save_menu_back_button.show()
	singleton.game_system.save_menu_saved_button.hide()
	singleton.Move_to_Button(singleton.game_system.save_menu_confirm_button)
	#-------------------------------------------------------------------------------
	await singleton.game_system.next_signal
	await singleton.game_system.Dialogue_Close_and_Exit()
#-------------------------------------------------------------------------------
func Save_Menu_Yes_Button():
	singleton.game_system.save_menu_confirm_button.hide()
	singleton.game_system.save_menu_teleport_button.hide()
	singleton.game_system.save_menu_back_button.hide()
	singleton.game_system.save_menu_saved_button.show()
	#-------------------------------------------------------------------------------
	singleton.game_system.Save_All_Data(name)
	#-------------------------------------------------------------------------------
	singleton.Move_to_Button_by_Saved(singleton.game_system.save_menu_saved_button)
#-------------------------------------------------------------------------------
func Save_Menu_Saved_Button():
	singleton.game_system.save_menu.hide()
	singleton.Common_Submited()
	singleton.game_system.next_signal.emit()
#-------------------------------------------------------------------------------
func Save_Menu_No_Button():
	singleton.game_system.save_menu.hide()
	singleton.Common_Submited()
	singleton.game_system.next_signal.emit()
#-------------------------------------------------------------------------------
