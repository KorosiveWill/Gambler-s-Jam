extends Node2D
var highestCompletedPoints = 0 #stores high score for the farthest level you've reached
var level = "1"
var cooldown = false
var cdTime = 0.2
var scrollCD = false
@onready var playButton: Button = $Play
@onready var highscore: Label = $highscore

func updateScroll():
	scrollCD = false
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton  and not cooldown:
		var rot = $gear.rotation
		var gearSounds = [preload("uid://bhciwe4ho8cpw"), preload("uid://ddrfqatcypy3h")]
		var sound = gearSounds.pick_random()
		if event.button_index == MOUSE_BUTTON_WHEEL_UP and not level == "4" and not scrollCD:
			var tween = get_tree().create_tween()
			tween.tween_property($gear,"rotation",rot + deg_to_rad(30) ,1.2)
			tween.finished.connect(updateScroll)
			level = str(clamp(int(level) + 1,1,4))
			cooldown = true
			scrollCD = true
			$gearsfx.stream = sound
			$gearsfx.play()
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN and not level == "1" and not scrollCD:
			var tween = get_tree().create_tween()
			tween.tween_property($gear,"rotation",rot - deg_to_rad(30) ,1.2)
			tween.finished.connect(updateScroll)
			level = str(clamp(int(level) - 1,1,4))
			cooldown = true
			scrollCD = true
			$gearsfx.stream = sound
			$gearsfx.play()
		$levelName.text = "Level " + level
		highscore.text = "High Score: \n"  + str(PlayerData.levels[level][2])
		if cooldown:
			await get_tree().create_timer(cdTime).timeout
			cooldown = false
func _on_play_pressed() -> void:
	PlayerData.currentLevel = level
	get_tree().change_scene_to_file("res://levels/game_level.tscn")
