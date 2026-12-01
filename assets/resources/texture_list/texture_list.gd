class_name Texture_List
extends Resource

@export var name : String
@export var textures : Array[Texture]

func _init(p_name = "", p_textures = [] as Array[Texture]):
	name = p_name
	textures = p_textures
