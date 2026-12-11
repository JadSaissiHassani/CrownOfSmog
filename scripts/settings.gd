
extends Control
# Attach to the root of settings.tscn
# Children: VBoxContainer with VolumeLabel, VolumeSlider (HSlider),
#           FullscreenCheck (CheckButton), BackButton
 
@onready var volume_slider: HSlider = $VBoxContainer/VolumeSlider
@onready var fullscreen_check: CheckBox = $VBoxContainer/FullscreenCheck
 
func _ready() -> void:
	var bus := AudioServer.get_bus_index("Master")
	volume_slider.min_value = 0.0
	volume_slider.max_value = 1.0
	volume_slider.step = 0.05
	volume_slider.value = db_to_linear(AudioServer.get_bus_volume_db(bus))
	fullscreen_check.button_pressed = DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
 
	volume_slider.value_changed.connect(_on_volume_changed)
	fullscreen_check.toggled.connect(_on_fullscreen_toggled)
	$VBoxContainer/BackButton.pressed.connect(_on_back)
 
func _on_volume_changed(value: float) -> void:
	var bus := AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus, linear_to_db(value))
	AudioServer.set_bus_mute(bus, value <= 0.0)
 
func _on_fullscreen_toggled(on: bool) -> void:
	if on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
 
func _on_back() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
