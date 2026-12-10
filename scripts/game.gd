extends Node
# Autoload this as "Global" (Project > Project Settings > Globals)

const CHARACTERS := [
	preload("res://scenes/player_1.tscn"),
	preload("res://scenes/player_2.tscn"),
	preload("res://scenes/player_3.tscn"),
]

var selected_character := 0
