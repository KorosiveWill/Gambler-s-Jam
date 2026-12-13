extends Node2D
var highestCompletedPoints = 0 #stores high score for the farthest level you've reached


func _ready() -> void:
	PlayerData.currentLevel = "3"

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/game_level.tscn")
