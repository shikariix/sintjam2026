extends Node
class_name KidsManager

@export var kids_list : Kid_List

func _ready():
	if SinterGlobal.kids_manager == null:
		SinterGlobal.kids_manager = self

func _set_random_kids():
	var all_kids = kids_list.kids
	all_kids.shuffle()
	var selection : Array[Kid_Data] = []
	for i in 6:
		selection.append(all_kids[i])
	SinterGlobal.kids = selection
