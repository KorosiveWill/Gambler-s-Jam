extends Control
var level_select = preload("uid://bv4ainlk5ut3o")
func _ready():
	$Control/bg.play("idle")
	
func _process(delta: float) -> void:
	if Input.is_anything_pressed():
		$Control/bg.play('clicked')

func _on_bg_animation_finished() -> void:
	$Control.queue_free()
	var levelselect = level_select.instantiate()
	set_process(false)
	add_child(levelselect)
