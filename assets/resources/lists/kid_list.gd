class_name Kid_List
extends Resource

@export var name : String
@export var kids : Array[Kid_Data]

func _init(p_name = "", p_kids = [] as Array[Kid_Data]):
	name = p_name
	kids = p_kids
