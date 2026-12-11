extends Node2D
@onready var left: Sprite2D = $left
@onready var down: Sprite2D = $down
@onready var up: Sprite2D = $up
@onready var right: Sprite2D = $right
@onready var midi_player: MidiPlayer = $MidiPlayer
@onready var song_player: AudioStreamPlayer = $SongPlayer
@onready var midi_predictor: MidiPlayer = $midiPredictor
@onready var points_label: Label = $Points
@onready var combo_label: Label = $ComboLabel

@onready var listeners = [left,down,up,right]
@onready var nextNote = [-1,-1,-1,-1] #contains times in songPlayer for the next note
@onready var nextNextNote = [-1,-1,-1,-1] #used incase note passes listener without being pressed
var listenerDistance : float = 610.0
const MASTER_SPEED = 5
const MASTER_TRACKS = 4
const MASTER_FAKES = false #if there should be fake notes included
var fall_speed: float = 5
var tracks = 4
var fakes = false
var fallTimeRecip = fall_speed * 60 / listenerDistance
var fallTime = 1 / fallTimeRecip

var songBegan

var points : int = 0
var point_multiplier = 1

var combo = 0
var comboLevel : String = "1":
	set(value):
		comboLevel = str(clamp(int(value),1,11))
var comboDifferenceMade = false
var comboLevels = {"11" : 11, "10": 10, "9": 9, "8": 8, "7": 7, "6": 6, "5": 5, "4": 4, "3": 3, "2": 2, "1": 0}

func updateStats():	
	points_label.text = "Points: " + str(points)
	for level in comboLevels:
		if combo >= comboLevels[level]:
			comboLevel = level
			break
	combo_label.text = "Combo: " + str(combo) + " Level: " + comboLevel
	#update difficulty logic
	match comboLevel:
		"1": #reset everything
			fall_speed = MASTER_SPEED
			fakes = MASTER_FAKES
			tracks = MASTER_TRACKS
		"2","4","6","8","10": #increase speed
			fall_speed += 1
		"5","11":
			#add more notes
			pass
		"3","7","9":
			#gimmick notes
			pass
		
	print(fall_speed)
func _ready() -> void:
	initSong(midi_player,song_player,10)
	
func initSong(midi: MidiPlayer,ASP : AudioStreamPlayer, maxStartTime):
	var firstNoteTime : float = -1.0
	for note in midi_predictor.get_notes_around(0,0,maxStartTime or 10):
		if note.channel >= 0 and note.channel <= 3:
			if firstNoteTime == -1.0:
				firstNoteTime = note.time
			if nextNote[note.channel] == -1:
				#initializes first note times in the array
				nextNote[note.channel] = note.time
	midi_predictor.note.connect(_on_note)
	midi.note.connect(_on_music_note)
	midi_predictor.play()
	midi.link_audio_stream_player([ASP])
	await get_tree().create_timer(firstNoteTime + fallTime).timeout
	midi.play()
	songBegan = true
func _on_note(event,track):
	#THIS IS FOR THE PREDICTOR
	if event.channel >= 0 and event.channel <= 3:
		if (event['subtype'] == MIDI_MESSAGE_NOTE_ON): # note on
			listeners[event.channel].CreateFallingKey(fall_speed)
		elif (event['subtype'] == MIDI_MESSAGE_NOTE_OFF): # note off
			pass
func _on_music_note(event,track):
	#THIS IS FOR THE SONG
	if event.channel >= 0 and event.channel <= 3:
		if (event['subtype'] == MIDI_MESSAGE_NOTE_ON): # when the note plays in the track
			pass
		elif (event['subtype'] == MIDI_MESSAGE_NOTE_OFF): # note off
			pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
