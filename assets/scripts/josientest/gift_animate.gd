extends TextureRect

@export var animation_curve : Curve

var tween : Tween
var start_position : Vector2
const end_position : Vector2 = Vector2(375, 756)
const tween_duration : float = 1.5

func _ready():
	visible = false
	if SinterGlobal.gift_manager.animated_gift == null:
		SinterGlobal.gift_manager.animated_gift = self

func _start_tumble(tex : Texture, start_pos : Vector2):
	texture = tex
	start_position = start_pos
	position = start_position
	visible = true
	if tween != null:
		tween.kill()
	tween = get_tree().create_tween()
	tween.tween_method(_animate, 0.0, 1.0, tween_duration)
	tween.tween_callback(_disappear)

func _animate(value : float):
	position.x = lerp(start_position.x, end_position.x, value)
	position.y = lerp(start_position.y, end_position.y, animation_curve.sample(value))
	rotation -= .2

func _disappear():
	tween.kill()
	visible = false
