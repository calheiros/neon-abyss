extends Node3D

var label: Label

func show_message(msg):
	if label:
		label.show_message(msg)
