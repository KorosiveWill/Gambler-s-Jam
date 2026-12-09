extends Sprite2D

@export var fall_speed: float = 1
var init_y_position : float = -3

#true if falling key has passed the allowed input frame
var has_passed: bool = false

func _init():
	set_process(false)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position += Vector2(0,fall_speed)
	if global_position.y == 610:
		print("here")


func Setup(target_x: float, target_frame : int):
	global_position = Vector2(target_x,init_y_position)
	frame = target_frame
	
	set_process(true)


func _on_destroy_timer_timeout() -> void:
	queue_free()
