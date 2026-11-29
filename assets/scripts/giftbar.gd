extends Control

@export var debug_data: Array[Gift_Data]
var gift_container: Container
var draggable_gift_ui: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gift_container = $HBoxContainer
	draggable_gift_ui = load("res://assets/scenes/ui/ui_draggable_gift.tscn")
	
	if (debug_data):
		display_gifts(debug_data)

func display_gifts(gifts: Array[Gift_Data]) -> void:
	#instantiate scene for every gift in array
	for gift in gifts:
		var instance = draggable_gift_ui.instantiate() as Draggable
		instance.set_gift(gift)
		gift_container.add_child(instance)
