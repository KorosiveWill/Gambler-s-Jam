extends Node2D
var highestCompletedPoints = 0 #stores high score for the farthest level you've reached
var level = "1"
var cooldown = false
var cdTime = 0.2
@onready var playButton: Button = $Play
@onready var highscore: Label = $highscore

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton  and not cooldown:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			level = str(clamp(int(level) + 1,1,3))
			cooldown = true
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			level = str(clamp(int(level) - 1,1,3))
			cooldown = true
		playButton.text = "Level " + level
		highscore.text = "High Score: "  + str(PlayerData.levels[level][2])
		if cooldown:
			await get_tree().create_timer(cdTime).timeout
			cooldown = false
func _on_play_pressed() -> void:
	PlayerData.currentLevel = level
	get_tree().change_scene_to_file("res://levels/game_level.tscn")
