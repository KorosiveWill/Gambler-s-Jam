extends Node2D
@onready var left: Sprite2D = $left
@onready var down: Sprite2D = $down
@onready var up: Sprite2D = $up
@onready var right: Sprite2D = $right

@onready var listeners = [left,down,up,right]
# Called when the node enters the scene tree for the first time.
var fallspeed = 1
func _ready() -> void:
	var noteFallTime = fallspeed * 2.5
	$MidiPredictor.play()
	await get_tree().create_timer(noteFallTime).timeout
	$MidiSong.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_midi_player_midi_event(channel: Variant, event: Variant) -> void:
	var chanNumbertoArray = channel.number - 1
	if event.type == 144:
		if chanNumbertoArray > -1 and chanNumbertoArray < 5:
			listeners[chanNumbertoArray].CreateFallingKey()
