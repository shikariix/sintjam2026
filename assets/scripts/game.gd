extends Control
class_name Game

#game script keeps track of current game state

@export var all_kids: Array[Kid_Data] 

@onready var grote_boek: GroteBoek = $GroteBoek

# Called when the node enters the scene tree for the first time.
func _initialize() -> void:
	pass
	#grote_boek.init_kids_in_book(all_kids)
	#start_dorp_scene()
