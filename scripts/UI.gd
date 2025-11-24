extends Node

var _dialog_box: PanelContainer
var _action_label: Label
var _action_icon: TextureRect

func init(dialog_box: PanelContainer, action_label: Label, action_icon: TextureRect):
	_dialog_box = dialog_box
	_action_label = action_label
	_action_icon = action_icon

func write_info(msg: String):
	assert(_dialog_box != null, "_dialog_box is not initialized")
	_dialog_box.write_message(msg)

func clear_info():
	if _dialog_box:
		_dialog_box.clear_message()

func write_action(msg: String, icon_path: String):
	assert(_action_label != null, "_action_label is not initialized")
	_action_label.text = msg
	_action_label.show()

	if _action_icon:
		if (icon_path != ""):
			_action_icon.texture = load(icon_path)
			_action_icon.show()
		else:
			_action_icon.hide()

func clear_action():
	if _action_label and _action_label.is_visible_in_tree():
		_action_label.hide()
		print("action cleaned")

	if _action_icon and _action_icon.is_visible_in_tree():
		_action_icon.hide()
		print("action cleaned")
