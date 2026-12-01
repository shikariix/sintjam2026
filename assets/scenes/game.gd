extends Control
class_name Game

#game script keeps track of current game state

@export var all_kids: Array[Kid_Data] 

var purchased_gifts: Array[Gift_Data]

@onready var grote_boek: Grote_Boek = $GroteBoek
@onready var dorp_scene: Dorp_Scene = $DorpScene
var shop_scene: Control

# Called when the node enters the scene tree for the first time.
func _initialize() -> void:
	grote_boek.init_kids_in_book(all_kids)
	start_dorp_scene()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func add_gift(new_gift: Gift_Data) -> void:
	purchased_gifts.append(new_gift)
	
func remove_gift(index: int) -> void:
	purchased_gifts.remove_at(index)

func start_dorp_scene() -> void:
	dorp_scene.set_kid_icons(all_kids)
	dorp_scene.show()
