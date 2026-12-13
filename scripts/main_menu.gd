extends Control
var level_select = preload("uid://bv4ainlk5ut3o")
var clicked = false
@onready var sfx: AudioStreamPlayer2D = $Control/sfx
@onready var texture: AudioStreamPlayer2D = $Control/texture

func _ready():
	var tween = get_tree().create_tween()
	tween.tween_property($Control/bg,'modulate',Color.WHITE,3)
	texture.play()
	sfx.play()
	await get_tree().create_timer(3).timeout
	begin()
	
func begin():
	$song.play()
	#$Control/bg.play("idle")
	$song.volume_db = -80
	var tween = get_tree().create_tween()
	tween.tween_property($song,"volume_db",0,1.5)
func _process(delta: float) -> void:
	if Input.is_anything_pressed() and clicked == false:
		$Control/bg.play('clicked')
		clicked = true

func _on_bg_animation_finished() -> void:
	$Control.queue_free()
	var levelselect = level_select.instantiate()
	var tween = get_tree().create_tween()
	tween.set_parallel(true)
	tween.tween_property($song,"volume_db",-15,1.5)
	tween.tween_property(texture,"volume_db",10,1.5)
	set_process(false)
	add_child(levelselect)
