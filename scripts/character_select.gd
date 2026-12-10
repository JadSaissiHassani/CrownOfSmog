extends Control
# Attach to the root of character_select.tscn
# Children: HBoxContainer with Button1, Button2, Button3
 
func _ready() -> void:
	$HBoxContainer/Button1.pressed.connect(_pick.bind(0))
	$HBoxContainer/Button2.pressed.connect(_pick.bind(1))
	$HBoxContainer/Button3.pressed.connect(_pick.bind(2))
 
func _pick(index: int) -> void:
	Global.selected_character = index
	get_tree().change_scene_to_file("res://scenes/game.tscn")
 
