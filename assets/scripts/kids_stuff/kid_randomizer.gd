extends Control
class_name KidRandomizer

@export var can_randomize : bool = true
@export var kid : Display_Kid
@export var timeout : float = 1

var random_kid : Kid_Data

var tween : Tween

func _ready():
	random_kid = Kid_Data.new()
	random_kid.name = "main menu random kid"
	_randomize()

func _randomize():
	if can_randomize:
		random_kid.hair_style = randi() % 16 as Kid_Data.HAIRSTYLE
		random_kid.hair_color = randi() % 8 as Kid_Data.HAIRCOLOR
		random_kid.skin_color = randi() % 7 as Kid_Data.SKINCOLOR
		random_kid.shirt_color = randi() % 11 as Kid_Data.CLOTHESCOLOR
		random_kid.pants_color = randi() % 11 as Kid_Data.CLOTHESCOLOR
		random_kid.shoes_color = randi() % 11 as Kid_Data.CLOTHESCOLOR
		kid._apply_kid_data(random_kid)
	if tween != null:
		tween.kill()
	tween = get_tree().create_tween()
	tween.tween_interval(timeout)
	tween.tween_callback(_randomize)
