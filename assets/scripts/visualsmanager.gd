extends Node

@export var wobble_slider : Slider
@export var wobbly_materials : Array[Material]

func _ready():
	wobble_slider.value_changed.connect(_slider_changed)

func _slider_changed(value : float):
	SinterGlobal.wobble_intensity = value * .4
	for material in wobbly_materials:
		material.set_shader_parameter("wiggle_intensity", value * .4)
