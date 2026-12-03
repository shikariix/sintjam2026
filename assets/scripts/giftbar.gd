extends Control
class_name Giftbar

@export var debug_data: Array[Gift_Data]
@onready var gift_container = $HBoxContainer
var draggable_gift_ui: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	draggable_gift_ui = load("res://assets/scenes/ui/ui_draggable_gift.tscn")
	
	if (debug_data):
		display_gifts(debug_data)
#display all gifts at once

func display_gifts(gifts: Array[Gift_Data]) -> void:
	#instantiate scene for every gift in array
	for gift in gifts:
		add_gift_to_display(gift)

#add a single gift to display
func add_gift_to_display(gift: Gift_Data) -> void:
	var instance = draggable_gift_ui.instantiate() as Draggable
	instance.set_gift(gift)
	instance.id = gift_container.get_child_count()
	gift_container.add_child(instance)
