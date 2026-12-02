extends Node

# global values
var gamemode : GAMEMODE = GAMEMODE.SIMPLE
var kids : Array[Kid_Data]
var music_volume : float = 1.0
var sfx_volume : float = 1.0
var wobble_intensity : float = .2

# instances that sign themselves up to Global
var scene_manager : SceneManager
var panel_fade_manager : PanelFadeManager
var kids_manager : KidsManager
var gift_manager : GiftManager
#var audio_manager : AudioManager

# enums
enum GAMEMODE { SIMPLE, COMPLEX }
