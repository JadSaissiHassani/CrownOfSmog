
extends Node2D
# Attach to the root of game.tscn. Add a Marker2D named "PlayerSpawn"
# where the player should appear, and delete the old player from game.tscn.
 
@onready var spawn: Marker2D = $PlayerSpawn
 
func _ready() -> void:
	var player = Global.CHARACTERS[Global.selected_character].instantiate()
	player.global_position = spawn.global_position
	player.add_to_group("player")
	add_child(player)
 
