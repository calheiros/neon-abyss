extends Node3D

@onready var label = $CanvasLayer/Label

func _ready():
	Global.label = label

func _process(_delta):
	pass
