extends Node
class_name Singleton
#-------------------------------------------------------------------------------
#region VARIABLES
#-------------------------------------------------------------------------------
var game_system: Game_System
const cancelInput: String = "ui_cancel"
@export_category("SFX")
@export var audioStreamPlayer_selected: AudioStreamPlayer
@export var audioStreamPlayer_submit: AudioStreamPlayer
@export var audioStreamPlayer_cancel: AudioStreamPlayer
@export var audioStreamPlayer_equip: AudioStreamPlayer
@export var audioStreamPlayer_unequip: AudioStreamPlayer
@export var audioStreamPlayer_shop: AudioStreamPlayer
@export var audioStreamPlayer_enter_battle: AudioStreamPlayer
@export var audioStreamPlayer_escape_battle: AudioStreamPlayer
@export var audioStreamPlayer_damage: AudioStreamPlayer
@export var audioStreamPlayer_reflect: AudioStreamPlayer
@export var audioStreamPlayer_miss: AudioStreamPlayer
@export var audioStreamPlayer_down: AudioStreamPlayer
@export var audioStreamPlayer_heal: AudioStreamPlayer
@export var audioStreamPlayer_heal_tp: AudioStreamPlayer
@export var audioStreamPlayer_damage_tp: AudioStreamPlayer
@export var audioStreamPlayer_status_remove: AudioStreamPlayer
@export var audioStreamPlayer_graze: AudioStreamPlayer
@export var audioStreamPlayer_chest_open: AudioStreamPlayer
@export var audioStreamPlayer_saved: AudioStreamPlayer
#-------------------------------------------------------------------------------
@export_category("BGM")
@export var audioStreamPlayer_bgm: AudioStreamPlayer
var bgm_position: float
#-------------------------------------------------------------------------------
@export var bgm_title: AudioStream
@export var bgm_stage1: AudioStream
@export var bgm_battle1: AudioStream
#-------------------------------------------------------------------------------
@export_category("Misc")
@export var fps_label: Label
@export var option_menu: Option_Menu
#-------------------------------------------------------------------------------
const saveData_name : String = "Save"
const saveData_path : String = "user://Save/"
var currentSaveData_Json: Dictionary;
#-------------------------------------------------------------------------------
const v_scroll_value: int = 90
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
#region MONOVEHABIOUR
#-------------------------------------------------------------------------------
func _ready() -> void:
	pass # Replace with function body.
#-------------------------------------------------------------------------------
func _process(_delta: float) -> void:
	#Set_FullScreen()
	#Set_Vsync()
	#Set_MouseMode()
	ResetGame()
	Show_fps()
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
#region BUTTON FUNCTIONS (WITH MOUSE CONTROL)
#-------------------------------------------------------------------------------
func Set_Dialogue_Button(_b:Button, _submit:Callable, _w:Callable, _s:Callable):
	Disconnect_Button(_b)
	_b.mouse_entered.connect(func():Mouse_Grab_Button(_b))
	_b.mouse_exited.connect(func():Mouse_Keep_Focus_When_Ext())
	#-------------------------------------------------------------------------------
	_b.gui_input.connect(
		#-------------------------------------------------------------------------------
		func(_event:InputEvent):
			#-------------------------------------------------------------------------------
			if(_event.is_action_pressed("ui_accept")):
				_submit.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("Input_W")):
				_w.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("Input_S")):
				_s.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("ui_up")):
				_w.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("ui_down")):
				_s.call()
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
	)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_Button(_b:Button, _selected:Callable, _submited:Callable) -> void:
	Disconnect_Button(_b)
	_b.focus_entered.connect(_selected)
	_b.mouse_entered.connect(func():Mouse_Grab_Button(_b))
	_b.mouse_exited.connect(func():Mouse_Keep_Focus_When_Ext())
	_b.pressed.connect(func():Mouse_Grab_Button_and_Submit(_b, _submited))
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_Button_WS(_b:Button, _selected:Callable, _submited:Callable, _w:Callable, _s:Callable) -> void:
	Disconnect_Button(_b)
	_b.focus_entered.connect(_selected)
	_b.mouse_entered.connect(func():Mouse_Grab_Button(_b))
	_b.mouse_exited.connect(func():Mouse_Keep_Focus_When_Ext())
	_b.pressed.connect(func():Mouse_Grab_Button_and_Submit(_b, _submited))
	#-------------------------------------------------------------------------------
	_b.gui_input.connect(
		#-------------------------------------------------------------------------------
		func(_event:InputEvent):
			#-------------------------------------------------------------------------------
			if(Input.is_action_pressed("Input_W")):
				_w.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("Input_S")):
				_s.call()
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
	)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_Button_WS_Up_Down(_b:Button, _selected:Callable, _submited:Callable, _w:Callable, _s:Callable) -> void:
	Disconnect_Button(_b)
	_b.focus_entered.connect(_selected)
	_b.mouse_entered.connect(func():Mouse_Grab_Button(_b))
	_b.mouse_exited.connect(func():Mouse_Keep_Focus_When_Ext())
	_b.pressed.connect(func():Mouse_Grab_Button_and_Submit(_b, _submited))
	#-------------------------------------------------------------------------------
	_b.gui_input.connect(
		#-------------------------------------------------------------------------------
		func(_event:InputEvent):
			#-------------------------------------------------------------------------------
			if(Input.is_action_pressed("ui_up")):
				_w.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("ui_down")):
				_s.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("Input_W")):
				_w.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("Input_S")):
				_s.call()
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
	)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_Button_AD_Left_Right(_b:Button, _selected:Callable, _submited:Callable, _a:Callable, _d:Callable) -> void:
	Disconnect_Button(_b)
	_b.focus_entered.connect(_selected)
	_b.mouse_entered.connect(func():Mouse_Grab_Button(_b))
	_b.mouse_exited.connect(func():Mouse_Keep_Focus_When_Ext())
	_b.pressed.connect(func():Mouse_Grab_Button_and_Submit(_b, _submited))
	#-------------------------------------------------------------------------------
	_b.gui_input.connect(
		#-------------------------------------------------------------------------------
		func(_event:InputEvent):
			#-------------------------------------------------------------------------------
			if(_event.is_action_pressed("ui_left")):
				_a.call()
			#-------------------------------------------------------------------------------
			elif(_event.is_action_pressed("ui_right")):
				_d.call()
			#-------------------------------------------------------------------------------
			elif(_event.is_action_pressed("Input_A")):
				_a.call()
			#-------------------------------------------------------------------------------
			elif(_event.is_action_pressed("Input_D")):
				_d.call()
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
	)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_Button_WSAD(_b:Button, _selected:Callable, _submited:Callable, _w:Callable, _s:Callable, _a:Callable, _d:Callable) -> void:
	Disconnect_Button(_b)
	_b.focus_entered.connect(_selected)
	_b.mouse_entered.connect(func():Mouse_Grab_Button(_b))
	_b.mouse_exited.connect(func():Mouse_Keep_Focus_When_Ext())
	_b.pressed.connect(func():Mouse_Grab_Button_and_Submit(_b, _submited))
	#-------------------------------------------------------------------------------
	_b.gui_input.connect(
		#-------------------------------------------------------------------------------
		func(_event:InputEvent):
			#-------------------------------------------------------------------------------
			if(Input.is_action_pressed("Input_W")):
				_w.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("Input_S")):
				_s.call()
			#-------------------------------------------------------------------------------
			elif(_event.is_action_pressed("Input_A")):
				_a.call()
			#-------------------------------------------------------------------------------
			elif(_event.is_action_pressed("Input_D")):
				_d.call()
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
	)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_Button_WSAD_Left_Right(_b:Button, _selected:Callable, _submited:Callable, _w:Callable, _s:Callable, _a:Callable, _d:Callable) -> void:
	Disconnect_Button(_b)
	_b.focus_entered.connect(_selected)
	_b.mouse_entered.connect(func():Mouse_Grab_Button(_b))
	_b.mouse_exited.connect(func():Mouse_Keep_Focus_When_Ext())
	_b.pressed.connect(func():Mouse_Grab_Button_and_Submit(_b, _submited))
	#-------------------------------------------------------------------------------
	_b.gui_input.connect(
		#-------------------------------------------------------------------------------
		func(_event:InputEvent):
			#-------------------------------------------------------------------------------
			if(_event.is_action_pressed("ui_left")):
				_a.call()
			#-------------------------------------------------------------------------------
			elif(_event.is_action_pressed("ui_right")):
				_d.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("Input_W")):
				_w.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("Input_S")):
				_s.call()
			#-------------------------------------------------------------------------------
			elif(_event.is_action_pressed("Input_A")):
				_a.call()
			#-------------------------------------------------------------------------------
			elif(_event.is_action_pressed("Input_D")):
				_d.call()
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
	)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_Button_WSAD_Up_Down_Left_Right(_b:Button, _selected:Callable, _submited:Callable, _w:Callable, _s:Callable, _a:Callable, _d:Callable) -> void:
	Disconnect_Button(_b)
	_b.focus_entered.connect(_selected)
	_b.mouse_entered.connect(func():Mouse_Grab_Button(_b))
	_b.mouse_exited.connect(func():Mouse_Keep_Focus_When_Ext())
	_b.pressed.connect(func():Mouse_Grab_Button_and_Submit(_b, _submited))
	#-------------------------------------------------------------------------------
	_b.gui_input.connect(
		#-------------------------------------------------------------------------------
		func(_event:InputEvent):
			#-------------------------------------------------------------------------------
			if(Input.is_action_pressed("ui_up")):
				_w.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("ui_down")):
				_s.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("ui_left")):
				_a.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("ui_right")):
				_d.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("Input_W")):
				_w.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("Input_S")):
				_s.call()
			#-------------------------------------------------------------------------------
			elif(_event.is_action_pressed("Input_A")):
				_a.call()
			#-------------------------------------------------------------------------------
			elif(_event.is_action_pressed("Input_D")):
				_d.call()
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
	)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_Button_Up_Down_Left_Right(_b:Button, _selected:Callable, _submited:Callable, _up:Callable, _down:Callable, _left:Callable, _right:Callable) -> void:
	Disconnect_Button(_b)
	_b.focus_entered.connect(_selected)
	_b.mouse_entered.connect(func():Mouse_Grab_Button(_b))
	_b.mouse_exited.connect(func():Mouse_Keep_Focus_When_Ext())
	_b.pressed.connect(func():Mouse_Grab_Button_and_Submit(_b, _submited))
	#-------------------------------------------------------------------------------
	_b.gui_input.connect(
		#-------------------------------------------------------------------------------
		func(_event:InputEvent):
			#-------------------------------------------------------------------------------
			if(Input.is_action_pressed("ui_up")):
				_up.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("ui_down")):
				_down.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("ui_left")):
				_left.call()
			#-------------------------------------------------------------------------------
			elif(Input.is_action_pressed("ui_right")):
				_right.call()
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
	)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Disconnect_Button(_b:Button) -> void:
	Disconnect_All(_b.focus_entered)
	Disconnect_All(_b.mouse_entered)
	Disconnect_All(_b.pressed)
	Disconnect_All(_b.gui_input)
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
#region MOUSE CONTROL FUNCTIONS
#-------------------------------------------------------------------------------
func Mouse_Grab_Button(_control:Control):
	#-------------------------------------------------------------------------------
	if(_control.focus_mode == Control.FocusMode.FOCUS_ALL or _control.focus_mode == Control.FocusMode.FOCUS_CLICK):
		_control.grab_focus()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Mouse_Grab_Button_and_Submit(_c:Control, _submit:Callable):
	#-------------------------------------------------------------------------------
	if(_c.focus_mode == Control.FocusMode.FOCUS_ALL or _c.focus_mode == Control.FocusMode.FOCUS_CLICK):
		_c.grab_focus()
		_submit.call()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Mouse_Keep_Focus_When_Ext():
	var _control: Control = get_viewport().gui_get_focus_owner()
	#-------------------------------------------------------------------------------
	if(_control == null):
		return
	#-------------------------------------------------------------------------------
	if(_control.focus_mode == Control.FocusMode.FOCUS_ALL or _control.focus_mode == Control.FocusMode.FOCUS_CLICK):
		_control.grab_focus()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
#region CONTROL FUNCTIONS
#-------------------------------------------------------------------------------
func Set_OptionButtons(_ob:OptionButton, _selected:Callable, _submited:Callable, _canceled:Callable) -> void:
	Disconnect_OptionButtons(_ob)
	#-------------------------------------------------------------------------------
	_ob.focus_entered.connect(_selected)
	_ob.item_selected.connect(_submited)
	#-------------------------------------------------------------------------------
	_ob.gui_input.connect(
		#-------------------------------------------------------------------------------
		func(_event:InputEvent):
			#-------------------------------------------------------------------------------
			if(_event.is_action_pressed(cancelInput)):
				_canceled.call()
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
	)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Disconnect_OptionButtons(_ob:OptionButton):
	Disconnect_All(_ob.focus_entered)
	Disconnect_All(_ob.item_selected)
	Disconnect_All(_ob.gui_input)
#-------------------------------------------------------------------------------
func Set_CheckButton(_cb:CheckButton, _selected:Callable, _submited:Callable, _canceled:Callable) -> void:
	Disconnect_CheckButton(_cb)
	#-------------------------------------------------------------------------------
	_cb.focus_entered.connect(_selected)
	_cb.toggled.connect(_submited)
	#-------------------------------------------------------------------------------
	_cb.gui_input.connect(
		#-------------------------------------------------------------------------------
		func(_event:InputEvent):
			#-------------------------------------------------------------------------------
			if(_event.is_action_pressed(cancelInput)):
				_canceled.call()
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
	)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Disconnect_CheckButton(_cb:CheckButton):
	Disconnect_All(_cb.focus_entered)
	Disconnect_All(_cb.toggled)
	Disconnect_All(_cb.gui_input)
#-------------------------------------------------------------------------------
func Set_Slider(_sl:Slider,  _selected:Callable,  _submited:Callable,  _canceled:Callable) -> void:
	Disconnect_Slider(_sl)
	#-------------------------------------------------------------------------------
	_sl.focus_entered.connect(_selected)
	_sl.value_changed.connect(_submited)
	#-------------------------------------------------------------------------------
	_sl.gui_input.connect(
		#-------------------------------------------------------------------------------
		func(_event:InputEvent):
			#-------------------------------------------------------------------------------
			if(_event.is_action_pressed(cancelInput)):
				_canceled.call()
			#-------------------------------------------------------------------------------
		#-------------------------------------------------------------------------------
	)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Disconnect_Slider(_sl:Slider):
	Disconnect_All(_sl.focus_entered)
	Disconnect_All(_sl.value_changed)
	Disconnect_All(_sl.gui_input)
#-------------------------------------------------------------------------------
func Disconnect_All(_signal:Signal):
	var _dictionaryArray : Array = _signal.get_connections()
	#-------------------------------------------------------------------------------
	for _dictionary in _dictionaryArray:
		_signal.disconnect(_dictionary["callable"])
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
func Common_Selected() -> void:
	audioStreamPlayer_selected.play()
#-------------------------------------------------------------------------------
func Common_Submited() -> void:
	audioStreamPlayer_submit.play()
	audioStreamPlayer_selected.stop()
#-------------------------------------------------------------------------------
func Common_Canceled() -> void:
	audioStreamPlayer_cancel.play()
	audioStreamPlayer_selected.stop()
#-------------------------------------------------------------------------------
func Move_to_Button(_b:Button) -> void:
	_b.grab_focus()
#-------------------------------------------------------------------------------
func Move_to_Button_by_Submit(_b:Button):
	Move_to_Button(_b)
	Common_Submited()
#-------------------------------------------------------------------------------
func Move_to_Button_by_Equip(_b:Button):
	Move_to_Button(_b)
	audioStreamPlayer_selected.stop()
	audioStreamPlayer_equip.play()
#-------------------------------------------------------------------------------
func Move_to_Button_by_Unequip(_b:Button):
	Move_to_Button(_b)
	audioStreamPlayer_selected.stop()
	audioStreamPlayer_unequip.play()
#-------------------------------------------------------------------------------
func Move_to_Button_by_Saved(_b:Button):
	Move_to_Button(_b)
	audioStreamPlayer_selected.stop()
	audioStreamPlayer_saved.play()
#-------------------------------------------------------------------------------
func Move_to_Button_by_Cancel(_b:Button):
	Move_to_Button(_b)
	Common_Canceled()
#-------------------------------------------------------------------------------
func Play_SFX_Shop() -> void:
	audioStreamPlayer_shop.play()
#-------------------------------------------------------------------------------
func Play_SFX_Enter_Battle() -> void:
	audioStreamPlayer_enter_battle.play()
#-------------------------------------------------------------------------------
func Play_SFX_Escape_Battle() -> void:
	audioStreamPlayer_escape_battle.play()
#-------------------------------------------------------------------------------
func Play_SFX_Damage() -> void:
	audioStreamPlayer_damage.play()
#-------------------------------------------------------------------------------
func Play_SFX_Reflect() -> void:
	audioStreamPlayer_reflect.play()
#-------------------------------------------------------------------------------
func Play_SFX_Miss() -> void:
	audioStreamPlayer_miss.play()
#-------------------------------------------------------------------------------
func Play_SFX_Down() -> void:
	audioStreamPlayer_down.play()
#-------------------------------------------------------------------------------
func Play_SFX_Heal() -> void:
	audioStreamPlayer_heal.play()
#-------------------------------------------------------------------------------
func Play_SFX_Heal_TP() -> void:
	audioStreamPlayer_heal_tp.play()
#-------------------------------------------------------------------------------
func Play_SFX_Damage_TP() -> void:
	audioStreamPlayer_damage_tp.play()
#-------------------------------------------------------------------------------
func Play_SFX_Status_Remove() -> void:
	audioStreamPlayer_status_remove.play()
#-------------------------------------------------------------------------------
func Play_SFX_Chest_Open() -> void:
	audioStreamPlayer_chest_open.play()
#-------------------------------------------------------------------------------
func Play_BGM_Title():
	audioStreamPlayer_bgm.stream = bgm_title
	audioStreamPlayer_bgm.play()
#-------------------------------------------------------------------------------
func Play_BGM_Stage1():
	audioStreamPlayer_bgm.stream = bgm_stage1
	audioStreamPlayer_bgm.play()
#-------------------------------------------------------------------------------
func Play_BGM_Battle1():
	audioStreamPlayer_bgm.stream = bgm_battle1
	audioStreamPlayer_bgm.play()
#-------------------------------------------------------------------------------
func Pause_BGM():
	bgm_position = audioStreamPlayer_bgm.get_playback_position()
	audioStreamPlayer_bgm.stop()
#-------------------------------------------------------------------------------
func Stop_BGM():
	audioStreamPlayer_bgm.stop()
#-------------------------------------------------------------------------------
func Continue_BGM():
	audioStreamPlayer_bgm.play(bgm_position)
#-------------------------------------------------------------------------------
func Scroll_Richtext_Down(_richtext:RichTextLabel):
	var _old_value: float = _richtext.get_v_scroll_bar().value
	_richtext.get_v_scroll_bar().value += int(float(_richtext.get_theme_font_size("normal_font_size"))*17/12)	#NOTA: 17/12 es como una relacion par que quede más bonito.
	#-------------------------------------------------------------------------------
	if(_richtext.get_v_scroll_bar().value > _old_value):
		Common_Selected()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Scroll_Richtext_Up(_richtext:RichTextLabel):
	var _old_value: float = _richtext.get_v_scroll_bar().value
	_richtext.get_v_scroll_bar().value -= int(float(_richtext.get_theme_font_size("normal_font_size"))*17/12)
	#-------------------------------------------------------------------------------
	if(_richtext.get_v_scroll_bar().value < _old_value):
		Common_Selected()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func ScrollContainer_Down(_scroll_container:ScrollContainer):
	var _old_value: float = _scroll_container.get_v_scroll_bar().value
	_scroll_container.get_v_scroll_bar().value += v_scroll_value
	#-------------------------------------------------------------------------------
	if(_scroll_container.get_v_scroll_bar().value > _old_value):
		singleton.Common_Selected()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func ScrollContainer_Up(_scroll_container:ScrollContainer):
	var _old_value: float = _scroll_container.get_v_scroll_bar().value
	_scroll_container.get_v_scroll_bar().value -= v_scroll_value
	#-------------------------------------------------------------------------------
	if(_scroll_container.get_v_scroll_bar().value < _old_value):
		singleton.Common_Selected()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Twin_Button_Array_Set_Navigation(_button_array_1:Array[Button], _button_array_2:Array[Button]):
	#-------------------------------------------------------------------------------
	if(_button_array_1.size() > 0):
		if(_button_array_1.size() > 1):
			var _button_first:Button = Get_Button_if_Exist_in_Array(_button_array_1[0], _button_array_2,0)
			Button_Set_Navigation(_button_array_1[0], _button_array_1[_button_array_1.size()-1], _button_array_1[1], _button_first, _button_first)
			#-------------------------------------------------------------------------------	
			for _i in range(1, _button_array_1.size()-1):
				var _button_mid:Button = Get_Button_if_Exist_in_Array(_button_array_1[_i], _button_array_2,_i)
				Button_Set_Navigation(_button_array_1[_i], _button_array_1[_i-1], _button_array_1[_i+1], _button_mid, _button_mid)
			#-------------------------------------------------------------------------------
			var _button_last:Button = Get_Button_if_Exist_in_Array(_button_array_1[_button_array_1.size()-1], _button_array_2, _button_array_2.size()-1)
			Button_Set_Navigation(_button_array_1[_button_array_1.size()-1], _button_array_1[_button_array_1.size()-2], _button_array_1[0], _button_last, _button_last)
		#-------------------------------------------------------------------------------
		else:
			var _button_first:Button = Get_Button_if_Exist_in_Array(_button_array_1[0], _button_array_2,0)
			Button_Set_Navigation(_button_array_1[0], _button_array_1[0], _button_array_1[0], _button_first, _button_first)
	#-------------------------------------------------------------------------------
	if(_button_array_2.size() > 0):
		if(_button_array_2.size() > 1):
			var _button_first:Button = Get_Button_if_Exist_in_Array(_button_array_2[0], _button_array_1,0)
			Button_Set_Navigation(_button_array_2[0], _button_array_2[_button_array_2.size()-1], _button_array_2[1], _button_first, _button_first)
			#-------------------------------------------------------------------------------
			for _i in range(1, _button_array_2.size()-1):
				var _button_mid:Button = Get_Button_if_Exist_in_Array(_button_array_2[_i], _button_array_1,_i)
				Button_Set_Navigation(_button_array_2[_i], _button_array_2[_i-1], _button_array_2[_i+1], _button_mid, _button_mid)
			#-------------------------------------------------------------------------------
			var _button_last:Button = Get_Button_if_Exist_in_Array(_button_array_2[_button_array_2.size()-1], _button_array_1, _button_array_1.size()-1)
			Button_Set_Navigation(_button_array_2[_button_array_2.size()-1], _button_array_2[_button_array_2.size()-2], _button_array_2[0], _button_last, _button_last)
		#-------------------------------------------------------------------------------
		else:
			var _button_first:Button = Get_Button_if_Exist_in_Array(_button_array_2[0], _button_array_1,0)
			Button_Set_Navigation(_button_array_2[0], _button_array_2[0], _button_array_2[0], _button_first, _button_first)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Get_Button_if_Exist_in_Array(_default_button:Button, _button_array:Array[Button], _index:int) ->Button:
	#-------------------------------------------------------------------------------
	if(_button_array.size()>0):
		_index = clampi(_index, 0, _button_array.size()-1)
		return _button_array[_index]
	#-------------------------------------------------------------------------------
	else:
		return _default_button
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Button_Array_Set_Vertical_Navigation(_button_array:Array[Button]):
	#-------------------------------------------------------------------------------
	if(_button_array.size() > 0):
		if(_button_array.size() > 1):
			Button_Set_Vertical_Navigation(_button_array[0], _button_array[_button_array.size()-1], _button_array[1])
			#-------------------------------------------------------------------------------
			for _i in range(1, _button_array.size()-1):
				Button_Set_Vertical_Navigation(_button_array[_i], _button_array[_i-1], _button_array[_i+1])
			#-------------------------------------------------------------------------------
			Button_Set_Vertical_Navigation(_button_array[_button_array.size()-1], _button_array[_button_array.size()-2], _button_array[0])
		#-------------------------------------------------------------------------------
		else:
			Button_Set_Vertical_Navigation(_button_array[0], _button_array[0], _button_array[0])
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Button_Set_Vertical_Navigation(_button:Button, _button_top:Button, _button_botton:Button):
	_button.focus_neighbor_top = _button_top.get_path()
	_button.focus_neighbor_bottom = _button_botton.get_path()
	_button.focus_neighbor_left = _button.get_path()
	_button.focus_neighbor_right = _button.get_path()
#-------------------------------------------------------------------------------
func Button_Array_Set_Horizontal_Navigation(_button_array:Array[Button]):
	#-------------------------------------------------------------------------------
	if(_button_array.size() > 0):
		if(_button_array.size() > 1):
			Button_Set_Horizontal_Navigation(_button_array[0], _button_array[_button_array.size()-1], _button_array[1])
			#-------------------------------------------------------------------------------
			for _i in range(1, _button_array.size()-1):
				Button_Set_Horizontal_Navigation(_button_array[_i], _button_array[_i-1], _button_array[_i+1])
			#-------------------------------------------------------------------------------
			Button_Set_Horizontal_Navigation(_button_array[_button_array.size()-1], _button_array[_button_array.size()-2], _button_array[0])
		#-------------------------------------------------------------------------------
		else:
			Button_Set_Horizontal_Navigation(_button_array[0], _button_array[0], _button_array[0])
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Button_Set_Horizontal_Navigation(_button:Button, _button_left:Button, _button_right:Button):
	_button.focus_neighbor_top = _button.get_path()
	_button.focus_neighbor_bottom = _button.get_path()
	_button.focus_neighbor_left = _button_left.get_path()
	_button.focus_neighbor_right = _button_right.get_path()
#-------------------------------------------------------------------------------
func Button_Set_Navigation(_button:Button, _button_top:Button, _button_botton:Button, _button_left:Button, _button_right:Button):
	_button.focus_neighbor_top = _button_top.get_path()
	_button.focus_neighbor_bottom = _button_botton.get_path()
	_button.focus_neighbor_left = _button_left.get_path()
	_button.focus_neighbor_right = _button_right.get_path()
#-------------------------------------------------------------------------------
func Button_Remove_Navigation(_button:Button):
	_button.focus_neighbor_top = _button.get_path()
	_button.focus_neighbor_bottom = _button.get_path()
	_button.focus_neighbor_left = _button.get_path()
	_button.focus_neighbor_right = _button.get_path()
#-------------------------------------------------------------------------------
func Destroy_Childrens(_node:Node):
	var children = _node.get_children()
	#-------------------------------------------------------------------------------
	for _child in children:
		_child.queue_free()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Destroy_Button_Array(_array_button:Array[Button]):
	#-------------------------------------------------------------------------------
	for _i in range(_array_button.size()-1, -1, -1):
		_array_button[_i].queue_free()
	#-------------------------------------------------------------------------------
	_array_button.clear()
#-------------------------------------------------------------------------------
func get_resource_filename(_resource: Resource) -> String:
	return _resource.resource_path.get_file().trim_suffix('.tres')
#-------------------------------------------------------------------------------
func get_instance_filename(_node: Node) -> String:
	return _node.scene_file_path.get_file().trim_suffix('.tscn')
#-------------------------------------------------------------------------------
func format_number_with_dots(_number: int) -> String:
	var _num_str: String = str(abs(_number))
	var _result: String = ""
	var _count: int = 0
	#-------------------------------------------------------------------------------
	for _i in range(_num_str.length() - 1, -1, -1):
		_result = _num_str[_i] + _result
		_count += 1
		#-------------------------------------------------------------------------------
		if(_count % 3 == 0 and _i != 0):
			_result = "." + _result
		#-------------------------------------------------------------------------------
	#-------------------------------------------------------------------------------
	if(_number < 0):
		_result = "-" + _result
	#-------------------------------------------------------------------------------
	return _result
#-------------------------------------------------------------------------------
func Show_fps():
	fps_label.text = str(Engine.get_frames_per_second()) + " fps."
#-------------------------------------------------------------------------------
#region DEBUG INPUTS
func Set_FullScreen() -> void:
	#-------------------------------------------------------------------------------
	if(Input.is_action_just_pressed("Debug_FullScreen")):
		var _wm: DisplayServer.WindowMode = DisplayServer.window_get_mode()
		#-------------------------------------------------------------------------------
		if(_wm == DisplayServer.WINDOW_MODE_FULLSCREEN):
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		#-------------------------------------------------------------------------------
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		#-------------------------------------------------------------------------------
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_Vsync() -> void:
	#-------------------------------------------------------------------------------
	if(Input.is_action_just_pressed("Debug_Vsync")):
		var _vs: DisplayServer.VSyncMode = DisplayServer.window_get_vsync_mode()
		#-------------------------------------------------------------------------------
		if(_vs == DisplayServer.VSYNC_DISABLED):
			DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
		#-------------------------------------------------------------------------------
		elif(_vs == DisplayServer.VSYNC_ENABLED):
			DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
		#-------------------------------------------------------------------------------
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Set_MouseMode() -> void:
	#-------------------------------------------------------------------------------
	if(Input.is_action_just_pressed("Debug_Mouse")):
		var _mm: Input.MouseMode = Input.mouse_mode
		#-------------------------------------------------------------------------------
		if(_mm == Input.MOUSE_MODE_VISIBLE):
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		#-------------------------------------------------------------------------------
		elif(_mm == Input.MOUSE_MODE_CAPTURED):
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		#-------------------------------------------------------------------------------
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func ResetGame() -> void:
	#-------------------------------------------------------------------------------
	if(Input.is_action_just_pressed("Debug_Reset")):
		get_tree().reload_current_scene()
	#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
#region PLAYER DATA SAVE SYSTEM
#-------------------------------------------------------------------------------
func SaveCurrent_SaveData_Json():
	Save_SaveData_Json(currentSaveData_Json, option_menu.saveIndex)
#-------------------------------------------------------------------------------
func Save_SaveData_Json(_saveData:Dictionary, _index:int):
	DirAccess.make_dir_absolute(saveData_path)
	#-------------------------------------------------------------------------------
	var _jsonString :String = JSON.stringify(_saveData, "\t")
	#-------------------------------------------------------------------------------
	var _jsonFile: FileAccess = FileAccess.open(Get_SaveDataPath_Json(_index),FileAccess.WRITE)
	_jsonFile.store_line(_jsonString)
	_jsonFile.close()
#-------------------------------------------------------------------------------
func Delete_SaveData_Json(_i:int) -> void:
	var _path: String = Get_SaveDataPath_Json(_i)
	#-------------------------------------------------------------------------------
	if(ResourceLoader.exists(_path)):
		DirAccess.remove_absolute(_path)
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func LoadCurrent_SaveData_Json() -> Dictionary:
	return Load_SaveData_Json(option_menu.saveIndex)
#-------------------------------------------------------------------------------
func Load_SaveData_Json(_i:int) -> Dictionary:
	var _path: String = Get_SaveDataPath_Json(_i)
	#-------------------------------------------------------------------------------
	if(ResourceLoader.exists(_path)):
		var _jsonFile: FileAccess = FileAccess.open(_path, FileAccess.READ)
		var _jsonString: String = _jsonFile.get_as_text()
		_jsonFile.close()
		var _saveData: Dictionary = JSON.parse_string(_jsonString)
		return _saveData
	#-------------------------------------------------------------------------------
	else:
		return CreateNew_SaveData_Json()
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func Does_SaveData_Json_Exist(_i:int) -> bool:
	var _path: String = Get_SaveDataPath_Json(_i)
	#-------------------------------------------------------------------------------
	if(ResourceLoader.exists(_path)):
		return true
	#-------------------------------------------------------------------------------
	else:
		return false
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
func CreateNew_SaveData_Json() -> Dictionary:
	var _saveData: Dictionary = {}
	#-------------------------------------------------------------------------------
	return _saveData
#-------------------------------------------------------------------------------
func Get_SaveDataPath_Json(_i:int) -> String:
	var _path: String = saveData_path+saveData_name+str(_i)+".json"
	return _path
#-------------------------------------------------------------------------------
func GetCurrent_SaveDataPath_Json() -> String:
	var _path: String = saveData_path + saveData_name + str(option_menu.saveIndex)+".json"
	return _path
#-------------------------------------------------------------------------------
#endregion
#-------------------------------------------------------------------------------
func Show_Current_SaveData_Informaiton(_label:Label, _face_array:Array[TextureRect], _level_array:Array[Label]):
	Show_SaveData_Informaiton(option_menu.saveIndex, _label, _face_array, _level_array)
#-------------------------------------------------------------------------------
func Show_SaveData_Informaiton(_save_index:int, _label:Label, _face_array:Array[TextureRect], _level_array:Array[Label]):
	var _exist: bool = Does_SaveData_Json_Exist(_save_index)
	#-------------------------------------------------------------------------------
	for _j in _face_array.size():
		_face_array[_j].hide()
	#-------------------------------------------------------------------------------
	if(_exist):
		var _save: Dictionary = Load_SaveData_Json(_save_index)
		#-------------------------------------------------------------------------------
		var _s: String = "Save Slot ["+str(_save_index)+"]"
		_s += "\n"
		_s += "* Time: 99:99:99"
		_s += "\n"
		var _current_save_spot: Dictionary = _save.get("current_save_spot", {})
		var _room: String = _current_save_spot.get("room_prefab", "").get_file().trim_suffix('.tscn')
		_s += "* Place: " +_room+"."
		_s += "\n"
		_s += "* Completed: 100%"
		#-------------------------------------------------------------------------------
		_label.text = _s
		#-------------------------------------------------------------------------------
		var _party_array: Array = _save.get("friend_party", [])
		var _party_array_size: int = clampi(_party_array.size(), 0, _face_array.size())
		#-------------------------------------------------------------------------------
		for _i in _party_array_size:
			var _fighter_data: Dictionary = _party_array[_i]
			#-------------------------------------------------------------------------------
			var _character_resource_path: String = _fighter_data.get("character_resource", "")
			var _character_resource: Character_Resource = load(_character_resource_path) as Character_Resource
			_face_array[_i].texture = _character_resource.face
			#-------------------------------------------------------------------------------
			var _level: int = _fighter_data.get("level", 0)
			_level_array[_i].text = "Nv."+str(_level)
			#-------------------------------------------------------------------------------
			_face_array[_i].show()
		#-------------------------------------------------------------------------------
	#-------------------------------------------------------------------------------
	else:
		var _s: String = "Save Slot ["+str(_save_index)+"]"
		_s += "\n"
		_s += "* Empty"
		_label.text = _s
	#-------------------------------------------------------------------------------
#-------------------------------------------------------------------------------
