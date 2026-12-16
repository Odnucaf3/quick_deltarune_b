extends Node
class_name Title_Scene
#-------------------------------------------------------------------------------
#region VARIABLES
#-------------------------------------------------------------------------------
@export var title_menu: Control
@export var title_menu_label: Label
@export var title_menu_button_start: Button
@export var title_menu_button_options: Button
@export var title_menu_button_credits: Button
@export var title_menu_button_quit: Button
#-------------------------------------------------------------------------------
@export var save_menu: Control
@export var save_menu_scroll_container: ScrollContainer
@export var save_menu_content: VBoxContainer
@export var save_button_prefab: PackedScene
var save_button_array: Array[Save_Button]
#-------------------------------------------------------------------------------
@export var load_0_menu: Control
@export var load_0_menu_save_label: Label
@export var load_0_menu_save_face_texture_array: Array[TextureRect]
@export var load_0_menu_save_level_label_array: Array[Label]
#-------------------------------------------------------------------------------
@export var load_1_menu: Control
@export var load_1_menu_start_button: Button
@export var load_1_menu_copy_button: Button
@export var load_1_menu_delete_button: Button
@export var load_1_menu_back_button: Button
#-------------------------------------------------------------------------------
@export var start_menu: Control
@export var start_menu_yes_button: Button
@export var start_menu_no_button: Button
#-------------------------------------------------------------------------------
@export var delete_menu: Control
@export var delete_menu_yes_button: Button
@export var delete_menu_no_button: Control
#-------------------------------------------------------------------------------
@export var credits_menu: Control
@export var credits_menu_root: ScrollContainer
@export var credits_menu_richtext: RichTextLabel
@export var credits_menu_button_0: Button
const save_data_size: int = 3
#-------------------------------------------------------------------------------
var nothing_cancel: Callable = func():pass
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
#region MONOVEHAVIOUR
#-------------------------------------------------------------------------------
func _ready() -> void:
	singleton.option_menu.Start()
	Set_Idiome()
	#-------------------------------------------------------------------------------
	title_menu.show()
	save_menu.hide()
	load_0_menu.hide()
	credits_menu.hide()
	singleton.Destroy_Childrens(save_menu_content)
	Set_Load_Menu_Navigation()
	#-------------------------------------------------------------------------------
	singleton.Play_BGM_Title()
	#-------------------------------------------------------------------------------
	Set_Save_Button_Array()
	Set_Title_Menu()
#-------------------------------------------------------------------------------
func _physics_process(_delta: float) -> void:
	#-------------------------------------------------------------------------------
	if(Input.is_action_just_pressed("Input_Pause")):
		nothing_cancel.call()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_Load_Menu_Navigation():
	#load_1_menu_copy_button.hide()
	#-------------------------------------------------------------------------------
	var _button_array: Array[Button] = [
		load_1_menu_start_button,
		load_1_menu_copy_button,
		load_1_menu_delete_button,
		load_1_menu_back_button
	]
	#-------------------------------------------------------------------------------
	singleton.Button_Array_Set_Vertical_Navigation(_button_array)
#-------------------------------------------------------------------------------
func Set_Title_Menu():
	#-------------------------------------------------------------------------------
	Set_Title_Menu_Navigation()
	singleton.Move_to_Button(title_menu_button_start)
	#-------------------------------------------------------------------------------
	var _submit_start:Callable = func():Title_Menu_Start_Button_Submit()
	var _submit_options:Callable = func():Title_Menu_Option_Button_Submit()
	var _submit_credits:Callable = func():Title_Menu_Credit_Button_Submit()
	var _submit_quit:Callable = func():Title_Menu_Quit_Button_Submit()
	var _selected:Callable = func():singleton.Common_Selected()
	#-------------------------------------------------------------------------------
	singleton.Set_Button(title_menu_button_start, _selected, _submit_start)
	singleton.Set_Button(title_menu_button_options, _selected, _submit_options)
	singleton.Set_Button(title_menu_button_credits, _selected, _submit_credits)
	singleton.Set_Button(title_menu_button_quit, _selected, _submit_quit)
	nothing_cancel = func():Title_Menu_Any_Button_Cancel()
#-------------------------------------------------------------------------------
func Set_Title_Menu_Navigation():
	#-------------------------------------------------------------------------------
	var _button_array:Array[Button] = [
		title_menu_button_start,
		title_menu_button_options,
		title_menu_button_credits,
		title_menu_button_quit
	]
	#-------------------------------------------------------------------------------
	singleton.Button_Array_Set_Vertical_Navigation(_button_array)
#-------------------------------------------------------------------------------
func Set_Credit_Menu():
	credits_menu_richtext.meta_clicked.connect(func(_meta:Variant):Hiperlink_Clicked(_meta))
	#-------------------------------------------------------------------------------
	var _selected: Callable = func(): singleton.Common_Selected()
	var _submit: Callable = func(): pass
	#-------------------------------------------------------------------------------
	var _w: Callable = func():
		singleton.ScrollContainer_Up(credits_menu_root)
	#-------------------------------------------------------------------------------
	var _s: Callable = func():
		singleton.ScrollContainer_Down(credits_menu_root)
	#-------------------------------------------------------------------------------
	singleton.Button_Remove_Navigation(credits_menu_button_0)
	singleton.Set_Button_WS_Up_Down(credits_menu_button_0, _selected, _submit, _w, _s)
	nothing_cancel = func(): credits_menu_Back_Button_Cancel()
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
#region TITLE MENU
#-------------------------------------------------------------------------------
func Title_Menu_Start_Button_Submit():
	Save_Menu_Set()
#-------------------------------------------------------------------------------
func Start_Game(_index: int):
	singleton.Common_Submited()
	#-------------------------------------------------------------------------------
	singleton.option_menu.Set_and_Save_SaveIndex(_index)
	#-------------------------------------------------------------------------------
	get_tree().change_scene_to_file("res://Nodes/Scenes/game_system.tscn")
#-------------------------------------------------------------------------------
func Title_Menu_Option_Button_Submit():
	singleton.option_menu.show()
	#-------------------------------------------------------------------------------
	var _selected:Callable = func():singleton.Common_Selected()
	var _submit:Callable = func():Option_Menu_Back_Button_Submit()
	#-------------------------------------------------------------------------------
	singleton.Set_Button(singleton.option_menu.back, _selected, _submit)
	nothing_cancel = func():Option_Menu_Back_Button_Cancel()
	#-------------------------------------------------------------------------------
	title_menu.hide()
	singleton.Move_to_Button(singleton.option_menu.back)
	singleton.Common_Submited()
#-------------------------------------------------------------------------------
func Title_Menu_Credit_Button_Submit() -> void:
	credits_menu.show()
	title_menu.hide()
	#-------------------------------------------------------------------------------
	Set_Credit_Menu()
	#-------------------------------------------------------------------------------
	credits_menu_richtext.get_v_scroll_bar().value = 0
	singleton.Move_to_Button(credits_menu_button_0)
	singleton.Common_Submited()
#-------------------------------------------------------------------------------
func Title_Menu_Quit_Button_Submit():
	singleton.Common_Submited()
	get_tree().quit()
#-------------------------------------------------------------------------------
func Title_Menu_Any_Button_Cancel():
	singleton.Move_to_Button(title_menu_button_quit)
	singleton.Common_Canceled()
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
#region OPTION MENU
#-------------------------------------------------------------------------------
func Option_Menu_Back_Button_Submit():
	Option_Menu_Back_Button_Common()
	singleton.Move_to_Button(title_menu_button_options)
	singleton.Common_Submited()
#-------------------------------------------------------------------------------
func Option_Menu_Back_Button_Cancel():
	Option_Menu_Back_Button_Common()
	singleton.Move_to_Button(title_menu_button_options)
	singleton.Common_Canceled()
#-------------------------------------------------------------------------------
func Option_Menu_Back_Button_Common() -> void:
	singleton.option_menu.Save_OptionSaveData_Json()
	singleton.option_menu.hide()
	Set_Idiome()
	title_menu.show()
	nothing_cancel = func(): Title_Menu_Any_Button_Cancel()
#-------------------------------------------------------------------------------
func Set_Idiome():
	#-------------------------------------------------------------------------------
	title_menu_label.text = "  "+tr("text_game_title")+"  "
	#-------------------------------------------------------------------------------
	title_menu_button_start.text = "  "+tr("text_start")+"  "
	title_menu_button_options.text = "  "+tr("text_options")+"  "
	#-------------------------------------------------------------------------------
	var _credits: String = tr("text_credits")
	title_menu_button_credits.text = "  "+_credits+"  "
	credits_menu_button_0.text = "  "+_credits+"  "
	#credits_menu_richtext.text = tr("credits_menu_richtext")
	#-------------------------------------------------------------------------------
	title_menu_button_quit.text = "  "+tr("text_quit_game")+"  "
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
#region CREDITS MENU
#-------------------------------------------------------------------------------
func credits_menu_Back_Button_Cancel():
	credits_menu.hide()
	title_menu.show()
	nothing_cancel = func(): Title_Menu_Any_Button_Cancel()
	singleton.Move_to_Button(title_menu_button_credits)
	singleton.Common_Canceled()
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
#region MISC
#-------------------------------------------------------------------------------
func Hiperlink_Clicked(_link:String):
	OS.shell_open(str(_link))
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
func Save_Menu_Set():
	Set_All_Save_Button_Array()
	nothing_cancel = func(): Save_Menu_Any_Button_Cancel()
	#-------------------------------------------------------------------------------
	title_menu.hide()
	save_menu.show()
	#-------------------------------------------------------------------------------
	singleton.Move_to_Button_by_Submit(save_button_array[0])
	save_menu_scroll_container.scroll_vertical = 0
	#-------------------------------------------------------------------------------
	#var _save_index: int = singleton.option_menu.saveIndex
	#singleton.Move_to_Button_by_Submit(save_button_array[_save_index])
	#save_menu_scroll_container.scroll_vertical = 150 * _save_index + 4 * 3
#-------------------------------------------------------------------------------
func Set_All_Save_Button_Array():
	#-------------------------------------------------------------------------------
	for _i in save_button_array.size():
		var _submit:Callable = func():Set_Load_Menu(_i)
		var _selected:Callable = func():singleton.Common_Selected()
		#-------------------------------------------------------------------------------
		singleton.Set_Button(save_button_array[_i], _selected, _submit)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_Save_Button_Array():
	#-------------------------------------------------------------------------------
	for _i in save_data_size:
		var _save_button: Save_Button = save_button_prefab.instantiate() as Save_Button
		#-------------------------------------------------------------------------------
		Show_SaveButton_SaveData_Information(_save_button, _i)
		_save_button.custom_minimum_size = Vector2(0, 150)
		#-------------------------------------------------------------------------------
		save_button_array.append(_save_button)
		save_menu_content.add_child(_save_button)
	#-------------------------------------------------------------------------------
	var _button_array: Array[Button] = Get_Save_Button_Array_as_Button_Array(save_button_array)
	singleton.Button_Array_Set_Vertical_Navigation(_button_array)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Show_SaveButton_SaveData_Information(_save_button:Save_Button, _index:int):
	singleton.Show_SaveData_Informaiton(_index, _save_button.label, _save_button.face_texture_array, _save_button.level_label_array)
#-------------------------------------------------------------------------------
func Save_Menu_Any_Button_Cancel():
	title_menu.show()
	save_menu.hide()
	singleton.Move_to_Button_by_Cancel(title_menu_button_start)
#-------------------------------------------------------------------------------
func Get_Save_Button_Array_as_Button_Array(_save_button_array:Array[Save_Button]) -> Array[Button]:
	var _button_array: Array[Button] = []
	#-------------------------------------------------------------------------------
	for _i in _save_button_array.size():
		_button_array.append(_save_button_array[_i])
	#-------------------------------------------------------------------------------
	return _button_array
#-------------------------------------------------------------------------------
func Set_Load_Menu(_index: int):
	load_0_menu.show()
	delete_menu.hide()
	save_button_array[_index].disabled = true
	#-------------------------------------------------------------------------------
	singleton.Show_SaveData_Informaiton(_index, load_0_menu_save_label, load_0_menu_save_face_texture_array, load_0_menu_save_level_label_array)
	var _exist: bool = singleton.Does_SaveData_Json_Exist(_index)
	#-------------------------------------------------------------------------------
	if(_exist):
		start_menu.hide()
		load_1_menu.show()
		#-------------------------------------------------------------------------------
		var _start_submit: Callable = func():Start_Game(_index)
		var _copy_submit: Callable = func():Copy_Menu_Set(_index, save_menu_scroll_container.scroll_vertical)
		var _delete_submit: Callable = func():Set_Delete_Menu(_index)
		var _back_submit: Callable = func():Load_Menu_Back_Button_Submit(_index)
		var _selected: Callable = func():singleton.Common_Selected()
		#-------------------------------------------------------------------------------
		singleton.Set_Button(load_1_menu_start_button, _selected, _start_submit)
		singleton.Set_Button(load_1_menu_copy_button, _selected, _copy_submit)
		singleton.Set_Button(load_1_menu_delete_button, _selected, _delete_submit)
		singleton.Set_Button(load_1_menu_back_button, _selected, _back_submit)
		#-------------------------------------------------------------------------------
		nothing_cancel = func(): Load_Menu_Any_Button_Cancel(_index)
		#-------------------------------------------------------------------------------
		singleton.Move_to_Button_by_Submit(load_1_menu_start_button)
	#-------------------------------------------------------------------------------
	else:
		start_menu.show()
		load_1_menu.hide()
		#-------------------------------------------------------------------------------
		var _yes_submit: Callable = func():Start_Game(_index)
		var _no_submit: Callable = func():Load_Menu_Back_Button_Submit(_index)
		var _selected: Callable = func():singleton.Common_Selected()
		#-------------------------------------------------------------------------------
		singleton.Set_Button(start_menu_yes_button, _selected, _yes_submit)
		singleton.Set_Button(start_menu_no_button, _selected, _no_submit)
		nothing_cancel = func(): Load_Menu_Any_Button_Cancel(_index)
		#-------------------------------------------------------------------------------
		singleton.Move_to_Button_by_Submit(start_menu_yes_button)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Load_Menu_Back_Button_Submit(_index: int):
	Load_Menu_Any_Button_Common(_index)
	singleton.Move_to_Button_by_Submit(save_button_array[_index])
#-------------------------------------------------------------------------------
func Load_Menu_Any_Button_Cancel(_index: int):
	Load_Menu_Any_Button_Common(_index)
	singleton.Move_to_Button_by_Cancel(save_button_array[_index])
#-------------------------------------------------------------------------------
func Load_Menu_Any_Button_Common(_index: int):
	load_0_menu.hide()
	save_button_array[_index].disabled = false
	nothing_cancel = func(): Save_Menu_Any_Button_Cancel()
#-------------------------------------------------------------------------------
func Set_Delete_Menu(_index: int):
	var _exist_0: bool = singleton.Does_SaveData_Json_Exist(_index)
	#-------------------------------------------------------------------------------
	if(_exist_0):
		load_1_menu.hide()
		delete_menu.show()
		#-------------------------------------------------------------------------------
		var _yes_submit: Callable = func():Delete_Menu_Yes_Button_Submit(_index)
		var _no_submit: Callable = func():Delete_Menu_No_Button_Submit(_index)
		var _selected: Callable = func():singleton.Common_Selected()
		#-------------------------------------------------------------------------------
		singleton.Set_Button(delete_menu_yes_button, _selected, _yes_submit)
		singleton.Set_Button(delete_menu_no_button, _selected, _no_submit)
		nothing_cancel = func(): Delete_Menu_Any_Button_Cancel(_index)
		#-------------------------------------------------------------------------------
		singleton.Move_to_Button_by_Submit(delete_menu_no_button)
	#-------------------------------------------------------------------------------
	else:
		singleton.Common_Canceled()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Delete_Menu_Yes_Button_Submit(_index: int):
	load_0_menu.hide()
	save_button_array[_index].disabled = false
	save_menu.show()
	nothing_cancel = func(): Save_Menu_Any_Button_Cancel()
	var _save_button: Save_Button = save_button_array[_index]
	singleton.Delete_SaveData_Json(_index)
	singleton.Show_SaveData_Informaiton(_index, _save_button.label, _save_button.face_texture_array, _save_button.level_label_array)
	singleton.Move_to_Button_by_Saved(_save_button)
#-------------------------------------------------------------------------------
func Delete_Menu_No_Button_Submit(_index: int):
	Delete_Menu_Any_Button_Common(_index)
	singleton.Move_to_Button_by_Submit(load_1_menu_delete_button)
#-------------------------------------------------------------------------------
func Delete_Menu_Any_Button_Cancel(_index: int):
	Delete_Menu_Any_Button_Common(_index)
	singleton.Move_to_Button_by_Cancel(load_1_menu_delete_button)
#-------------------------------------------------------------------------------
func Delete_Menu_Any_Button_Common(_index: int):
	load_1_menu.show()
	delete_menu.hide()
	nothing_cancel = func(): Load_Menu_Any_Button_Cancel(_index)
#-------------------------------------------------------------------------------
func Copy_Menu_Set(_index: int, _v_scroll: int):
	var _exist_0: bool = singleton.Does_SaveData_Json_Exist(_index)
	#-------------------------------------------------------------------------------
	if(_exist_0):
		load_0_menu.hide()
		save_button_array[_index].disabled = false
		singleton.Move_to_Button_by_Submit(save_button_array[_index])
		#-------------------------------------------------------------------------------
		for _i in save_button_array.size():
			var _exist_1: bool = singleton.Does_SaveData_Json_Exist(_i)
			var _selected: Callable = func():singleton.Common_Selected()
			#-------------------------------------------------------------------------------
			if(_exist_1):
				var _submit: Callable = func():singleton.Common_Canceled()
				singleton.Set_Button(save_button_array[_i], _selected, _submit)
			#-------------------------------------------------------------------------------
			else:
				var _submit: Callable = func():Copy_Menu_Save_Button_Submit(_index, _i)
				singleton.Set_Button(save_button_array[_i], _selected, _submit)
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
		nothing_cancel = func(): Copy_Menu_Any_Button_Cancel(_index, _v_scroll)
	#-------------------------------------------------------------------------------
	else:
		singleton.Common_Canceled()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Copy_Menu_Save_Button_Submit(_index_old: int, _index_new: int):
	var _savedata_old: Dictionary = singleton.Load_SaveData_Json(_index_old)
	singleton.Save_SaveData_Json(_savedata_old, _index_new)
	Show_SaveButton_SaveData_Information(save_button_array[_index_new], _index_new)
	#-------------------------------------------------------------------------------
	Set_All_Save_Button_Array()
	nothing_cancel = func():Save_Menu_Any_Button_Cancel()
	#-------------------------------------------------------------------------------
	singleton.Move_to_Button_by_Saved(save_button_array[_index_new])
#-------------------------------------------------------------------------------
func Copy_Menu_Any_Button_Cancel(_index: int, _v_scroll: int):
	load_0_menu.show()
	save_button_array[_index].disabled = true
	#-------------------------------------------------------------------------------
	save_menu_scroll_container.scroll_vertical = _v_scroll
	Set_All_Save_Button_Array()
	#-------------------------------------------------------------------------------
	singleton.Move_to_Button_by_Cancel(load_1_menu_copy_button)
	nothing_cancel = func():Load_Menu_Any_Button_Cancel(_index)
#-------------------------------------------------------------------------------
