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
@export var load_menu: Control
@export var load_menu_start_button: Button
@export var load_menu_copy_button: Button
@export var load_menu_delete_button: Button
@export var load_menu_back_button: Button
#-------------------------------------------------------------------------------
@export var credits_menu: Control
@export var credits_menu_root: ScrollContainer
@export var credits_menu_richtext: RichTextLabel
@export var credits_menu_button_0: Button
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
	load_menu.hide()
	credits_menu.hide()
	singleton.Destroy_Childrens(save_menu_content)
	Set_Load_Menu_Navigation()
	#-------------------------------------------------------------------------------
	singleton.Play_BGM_Title()
	#-------------------------------------------------------------------------------
	Set_Title_Menu()
#-------------------------------------------------------------------------------
func _physics_process(_delta: float) -> void:
	#-------------------------------------------------------------------------------
	if(Input.is_action_just_pressed("Input_Pause")):
		nothing_cancel.call()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_Load_Menu_Navigation():
	#-------------------------------------------------------------------------------
	var _button_array: Array[Button] = [
		load_menu_start_button,
		load_menu_copy_button,
		load_menu_delete_button,
		load_menu_back_button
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
	credits_menu_richtext.meta_clicked.connect(func(_meta:Variant):_richtextlabel_on_meta_clicked(_meta))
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
func Start_Game():
	singleton.Common_Submited()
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
func _richtextlabel_on_meta_clicked(_meta:Variant):
	# `meta` is not guaranteed to be a String, so convert it to a String
	# to avoid script errors at runtime.
	OS.shell_open(str(_meta))
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
func Save_Menu_Set():
	#-------------------------------------------------------------------------------
	for _i in 3:
		var _save_button: Save_Button = save_button_prefab.instantiate() as Save_Button
		#-------------------------------------------------------------------------------
		var _s: String = "Save Slot #"+str(_i)
		_s += "\n"
		_s += "* Time: 99:99:99"
		_s += "\n"
		_s += "* Completed: 100%"
		#-------------------------------------------------------------------------------
		_save_button.label.text = _s
		_save_button.custom_minimum_size = Vector2(0, 150)
		#-------------------------------------------------------------------------------
		var _submit:Callable = func():Set_Load_Menu(_i)
		var _selected:Callable = func():singleton.Common_Selected()
		#-------------------------------------------------------------------------------
		singleton.Set_Button(_save_button, _selected, _submit)
		#-------------------------------------------------------------------------------
		save_button_array.append(_save_button)
		save_menu_content.add_child(_save_button)
	#-------------------------------------------------------------------------------
	nothing_cancel = func(): Save_Menu_Any_Button_Cancel()
	#-------------------------------------------------------------------------------
	var _button_array: Array[Button] = Get_Save_Button_Array_as_Button_Array(save_button_array)
	singleton.Button_Array_Set_Vertical_Navigation(_button_array)
	#-------------------------------------------------------------------------------
	title_menu.hide()
	save_menu.show()
	singleton.Move_to_Button_by_Submit(save_button_array[0])
	save_menu_scroll_container.scroll_vertical = 0
#-------------------------------------------------------------------------------
func Save_Menu_Any_Button_Cancel():
	title_menu.show()
	save_menu.hide()
	singleton.Move_to_Button_by_Cancel(title_menu_button_start)
	#-------------------------------------------------------------------------------
	Destroy_Save_Button_Array(save_button_array)
#-------------------------------------------------------------------------------
func Get_Save_Button_Array_as_Button_Array(_save_button_array:Array[Save_Button]) -> Array[Button]:
	var _button_array: Array[Button] = []
	#-------------------------------------------------------------------------------
	for _i in _save_button_array.size():
		_button_array.append(_save_button_array[_i])
	#-------------------------------------------------------------------------------
	return _button_array
#-------------------------------------------------------------------------------
func Destroy_Save_Button_Array(_save_button_array:Array[Save_Button]):
	#-------------------------------------------------------------------------------
	for _i in range(_save_button_array.size()-1, -1, -1):
		_save_button_array[_i].queue_free()
	#-------------------------------------------------------------------------------
	_save_button_array.clear()
#-------------------------------------------------------------------------------
func Set_Load_Menu(_index: int):
	load_menu.show()
	save_button_array[_index].disabled = true
	#-------------------------------------------------------------------------------
	var _start_submit:Callable = func():Start_Game()
	var _back_submit:Callable = func():Load_Menu_Back_Button_Submit(_index)
	var _selected:Callable = func():singleton.Common_Selected()
	#-------------------------------------------------------------------------------
	singleton.Set_Button(load_menu_start_button, _selected, _start_submit)
	singleton.Set_Button(load_menu_back_button, _selected, _back_submit)
	nothing_cancel = func(): Load_Menu_Any_Button_Cancel(_index)
	#-------------------------------------------------------------------------------
	singleton.Move_to_Button_by_Submit(load_menu_start_button)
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
	load_menu.hide()
	save_button_array[_index].disabled = false
	nothing_cancel = func(): Save_Menu_Any_Button_Cancel()
#-------------------------------------------------------------------------------
