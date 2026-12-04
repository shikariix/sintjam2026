class_name GroteBoek
extends Control

@onready var book_UI: Boek_UI = $UI_Boek
@onready var giftbar: Giftbar = $GiftBar
@onready var boek: TextureButton = $boek_openclosebutton/Boek
@onready var kruisje: TextureButton = $boek_openclosebutton/Kruisje
@onready var opnieuw: Label = $boek_openclosebutton/Opnieuw
@onready var openclosebutton: Control = $boek_openclosebutton

func _initialize() -> void:
	init_kids_in_book(SinterGlobal.kids)
	#boek.visible = true
	#kruisje.visible = false
	#opnieuw.visible = false

func toggle_book(new_state: bool) -> void:
	book_UI.toggle_grote_boek(new_state)

func init_kids_in_book(kids: Array[Kid_Data]) -> void:
	book_UI.display_kids_info(kids)
	#boek.visible = true
	#kruisje.visible = false
	#opnieuw.visible = false

func _process_gift_score(data: Droppable):
	#attatch gift to matched kid
	book_UI.kid_display_nodes.filter(func (kid): return kid.current_kid == data.kid_container.current_kid).map(func(node: Display_Kid): node._apply_gift_data(data.dropped_gift))
	#boek.visible = false
	#kruisje.visible = false
	#opnieuw.visible = true
	openclosebutton.visible = false
	giftbar.visible = false
