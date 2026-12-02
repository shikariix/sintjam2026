class_name DorpScene
extends Control

@onready var droptarget_container = $droptargets
var droptargets: Array[Node]

func _initialize() -> void:
	droptargets = droptarget_container.get_children()
	set_kid_icons(SinterGlobal.kids)

func set_kid_icons(kids: Array[Kid_Data]) -> void:
	for i in kids.size():
		var kid_container = droptargets[i].get_node("PanelContainer/HBoxContainer/KidSize/KidContainer") as Display_Kid
		kid_container._apply_kid_data(kids[i])
