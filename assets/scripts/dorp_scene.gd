class_name DorpScene
extends Control

@onready var droptarget_container = $droptargets
var droptargets: Array[Droppable]
var kids_with_gifts: int = 0

func _initialize() -> void:
	droptargets.assign(droptarget_container.find_children("*", "Droppable", true, false))
	set_kid_icons(SinterGlobal.kids)

func set_kid_icons(kids: Array[Kid_Data]) -> void:
	for i in kids.size():
		var kid_container = droptargets[i].get_node("HBoxContainer/KidSize/KidContainer") as Display_Kid
		kid_container._apply_kid_data(kids[i])

func pass_gifts_to_book():
	droptargets.map(func (droptarget: Droppable): SinterGlobal.scene_manager.grote_boek._process_gift_score(droptarget))
	SinterGlobal.scene_manager._grote_boek_einddisplay()

func all_kids_have_gifts() -> bool:
	return kids_with_gifts == SinterGlobal.kids.size()

func _increase_kids_with_gift():
	kids_with_gifts += 1
	if (all_kids_have_gifts()):
		pass_gifts_to_book()
