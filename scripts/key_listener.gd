extends Sprite2D
@export var falling_key = preload("res://objects/falling_key.tscn")
@export var key_name: String = ""

var falling_key_queue = []
var action = 0


func _process(delta: float) -> void:
	if Input.is_action_just_pressed(key_name) and falling_key_queue.size() > 0:
		var key_to_pop = falling_key_queue.pop_front()
		key_to_pop.queue_free()
				
func CreateFallingKey():
	var fk_inst = falling_key.instantiate()
	get_tree().get_root().call_deferred("add_child",fk_inst)
	fk_inst.Setup(position.x, frame + 4)
	
	falling_key_queue.push_back(fk_inst)


func _on_random_spawn_timeout() -> void:
	#CreateFallingKey()
	#$randomSpawn.wait_time = randf_range(0.4,3)
	#$randomSpawn.start()
	pass
