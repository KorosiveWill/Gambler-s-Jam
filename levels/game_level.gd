extends Node2D
@onready var left: Sprite2D = $left
@onready var down: Sprite2D = $down
@onready var up: Sprite2D = $up
@onready var right: Sprite2D = $right
@onready var midi_player: MidiPlayer = $MidiPlayer
@onready var song_player: AudioStreamPlayer2D = $SongPlayer

@onready var listeners = [left,down,up,right]
var fallspeed = 1
func _ready() -> void:
	midi_player.note.connect(_on_note)
	midi_player.link_audio_stream_player([song_player])
	midi_player.play()

func _on_note(event,track):
	#Note tracks should be 2-5 (2 is leftmost listener, 5 is rightmost)
	if track >= 2 and track <= 5:
		var listenerNum = track - 2
		if (event['subtype'] == MIDI_MESSAGE_NOTE_ON): # note on
			print("Now!")
		elif (event['subtype'] == MIDI_MESSAGE_NOTE_OFF): # note off
			pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
