extends Node2D
var highestCompletedPoints = 0 #stores high score for the farthest level you've reached
var levels = {
"1" : [0, true], 
"2": [0, true], 
"3": [1000, false],
"4": [4000, false],
"5": [9000, false],
"6": [15000, false],
"7": [20000, false],
"9": [30000, false],
"10": [50000, false],
"11": [100000, false]
}

func _ready() -> void:
	#check for new unlocked levels each time this scene is loades
	for level in levels:
		if levels[level][1] == false:
			if highestCompletedPoints >= levels[level][0]:
				levels[level][1] = true

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/game_level.tscn")
