class_name GroteBoek
extends Control

var book_UI: Boek_UI

func _initialize() -> void:
	book_UI = $UI_Boek
	init_kids_in_book(SinterGlobal.kids)

func toggle_book(new_state: bool) -> void:
	book_UI.toggle_grote_boek(new_state)

func init_kids_in_book(kids: Array[Kid_Data]) -> void:
	book_UI.display_kids_info(kids)
