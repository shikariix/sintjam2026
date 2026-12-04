class_name GroteBoek
extends Control

@onready var book_UI: Boek_UI = $UI_Boek
@onready var giftbar: Giftbar = $GiftBar

func _initialize() -> void:
	init_kids_in_book(SinterGlobal.kids)

func toggle_book(new_state: bool) -> void:
	book_UI.toggle_grote_boek(new_state)

func init_kids_in_book(kids: Array[Kid_Data]) -> void:
	book_UI.display_kids_info(kids)

func _process_gift_score(data: Droppable):
	#attatch gift to matched kid
	book_UI.kid_display_nodes.filter(func (kid): return kid.current_kid == data.kid_container.current_kid).map(func(node: Display_Kid): node._apply_gift_data(data.dropped_gift))
	#for i in book_UI.kid_display_nodes.size():
	#	if (data.kid_container.current_kid == book_UI.kid_display_nodes[i].current_kid):
	#		book_UI.kid_display_nodes[i]._apply_gift_data(data.dropped_gift)
