extends Node
class_name AudioManager

@export var music_player : AudioStreamPlayer
@export var oneshot_player : AudioStreamPlayer

@export var music_intro : AudioStream
@export var button_sound : AudioStream
@export var sinterpraat_sound : Array[AudioStream]

var tween : Tween

func _ready():
	if SinterGlobal.audio_manager == null:
		SinterGlobal.audio_manager = self
		
		tween = get_tree().create_tween()
		tween.tween_interval(.5)
		tween.tween_callback(_play_music_intro)
		tween.tween_interval(1.52)
		tween.tween_callback(_play_music)

func _play_music_intro():
	oneshot_player.stream = music_intro
	oneshot_player.play()

func _play_music():
	music_player.play()

func _play_buttonsound():
	oneshot_player.stream = button_sound
	oneshot_player.play()

func _play_sinterpraat(index : int):
	oneshot_player.stream = sinterpraat_sound[index]
	oneshot_player.play()
