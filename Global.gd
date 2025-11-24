extends Node3D

var _player: CharacterBody3D
var paused = false

func is_mobile():
	return OS.get_name() == "Android" or OS.get_name() == "iOS"

func equipe_on_player(item):
	print("Call equipe on player " + item.name)
	if _player and item:
		if item.get_parent():
			item.get_parent().remove_child(item)
		_player.equipe_item(item)
		return true
	return false

func set_player(player: CharacterBody3D):
	_player = player

func get_player() -> CharacterBody3D:
	return _player
