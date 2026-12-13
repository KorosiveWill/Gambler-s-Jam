extends Sprite2D

@export var fall_speed: float = 300
var init_y_position : float = -3
var keyListener
#true if falling key has passed the allowed input frame
var has_passed: bool = false
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _init():
	set_process(false)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float):
	if not keyListener:
		return
	fall_speed = keyListener.game_level.fall_speed
	global_position.y += fall_speed
	if global_position.y >= get_viewport().get_visible_rect().size.y and keyListener.game_level.gameLost == false:
		keyListener.falling_key_queue.pop_front()
		keyListener.game_level.points += keyListener.accuracies["Miss"]
		keyListener.game_level.combo = 0
		keyListener.game_level.updateStats()
		keyListener.game_level.music_box.pause()
		queue_free()

func miss():
	var name
	match keyListener.listenerNum:
		1: name = "left"
		2: name = "down"
		3: name = "up"
		4: name = "right"
	var animName = "miss_" + name
	animation_player.play(animName)
	pass
func Setup(target_x: float, target_frame : int):
	global_position = Vector2(target_x,init_y_position)
	frame = target_frame
	#add idle animations for the keys here
	
	set_process(true)
