extends Sprite2D

@export var fall_speed: float = 5
var init_y_position : float = -3
var keyListener
#true if falling key has passed the allowed input frame
var has_passed: bool = false

func _init():
	set_process(false)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float):
	global_position.y += fall_speed
	if global_position.y >= get_viewport().get_visible_rect().size.y:
		keyListener.falling_key_queue.pop_front()
		keyListener.game_level.points += keyListener.accuracies["Miss"]
		keyListener.game_level.combo = 0
		keyListener.game_level.updateStats()
		queue_free()


func Setup(target_x: float, target_frame : int):
	global_position = Vector2(target_x,init_y_position)
	frame = target_frame
	
	set_process(true)
