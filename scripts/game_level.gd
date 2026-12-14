extends Node2D
@onready var left: Sprite2D = $left
@onready var down: Sprite2D = $down
@onready var up: Sprite2D = $up
@onready var right: Sprite2D = $right
@onready var midi_player = $MidiPlayer
@onready var song_player: AudioStreamPlayer = $SongPlayer
var midi_predictor
@onready var points_label: Label = $Points
@onready var combo_label: Label = $ComboLabel
@onready var music_box: AnimatedSprite2D = $musicBox
@onready var level_label: Label = $levelLabel
@onready var flame: AnimatedSprite2D = $flame

var currentLevel = "-1"
var songFiles = ["res://music/MusicBox-1.wav", "res://music/MusicBox-2.wav", "res://music/MusicBox-3.wav","res://music/MusicBox-4.wav"]
var midiFiles = ["res://music/MusicBox-1.mid", "res://music/MusicBox-3.mid", "res://music/MusicBox-3.mid","res://music/MusicBox-4.mid"]
@onready var midiPredictors = [$MidiPredictor1, $MidiPredictor2, $MidiPredictor3,$MidiPredictor4]
@onready var backgrounds = [preload("uid://dkbb6xw6rrpu6")]
@onready var listeners = [left,down,up,right]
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
var losePoints = -2000
var gameLost = false
var speedIncrement = 0


var combo = 0
var comboLevel : String = "1":
	set(value):
		comboLevel = str(clamp(int(value),1,11))
		point_multiplier = int(comboLevel)
var comboDifferenceMade = false
var comboLevels = {"11" : 80, "10": 60, "9": 55, "8": 50, "7": 45, "6": 40, "5": 35, "4": 30, "3": 20, "2": 10, "1": 0}

func updateStats():	
	points_label.text = "Points: " + str(points)
	if points < losePoints:
		#LOSING LOGIC
		lost()
	if combo == 0:
		comboLevel = "1"
		flame.visible = false
	for level in comboLevels:
		if combo > comboLevels[level] and int(level) > int(comboLevel):
			comboLevel = level
			$comboSfx.play()
			break
	combo_label.text = str(combo)
	level_label.text = comboLevel
	#update difficulty logic
	flame.visible = false
	match comboLevel:
		"1": #reset everything  
			fall_speed = MASTER_SPEED
			fakes = MASTER_FAKES
			tracks = MASTER_TRACKS
		"2","4","6","8","10": #increase speed
			fall_speed += speedIncrement
			pass
		"5","11":
			if comboLevel == "5":
				fall_speed += speedIncrement
			if comboLevel == "11":
				fall_speed += speedIncrement
				flame.visible = true
				flame.play("default")
		"3","7","9":
			fall_speed += speedIncrement
	fallTimeRecip = fall_speed * 60 / listenerDistance #this is not the best way to do this but no time
	fallTime = 1 / fallTimeRecip
func _ready() -> void:
	$Control/birds.play('fly')
	$Control/animationplayer.play('birds')
	flame.visible = false
	currentLevel = PlayerData.currentLevel
	if currentLevel == "1" or currentLevel == "2":
		$Control/bg.play("day")
	elif currentLevel == "3":
		$Control/bg.play("evening")
	elif currentLevel == "4":
		$Control/bg.play("night")
	midi_predictor = midiPredictors[int(currentLevel) -1]
	midi_player.midi.load_file(midiFiles[int(currentLevel) - 1])
	song_player.stream = load(songFiles[int(currentLevel)-1])
	initSong(midi_player,song_player)
	midi_player.finished.connect(gameWon)
func initSong(midi : MidiPlayer,ASP : AudioStreamPlayer):
	midi_predictor.note.connect(_on_note)
	midi_predictor.play()
	midi_predictor.current_time = fallTime
	midi.link_audio_stream_player([ASP])
	midi.play()
	songBegan = true
func _on_note(event,track):
	#THIS IS FOR THE PREDICTOR
	if event.channel >= 0 and event.channel <= tracks - 1:
		if (event['subtype'] == MIDI_MESSAGE_NOTE_ON): # note on
			var listenerNum
			if event.channel < 12:
				listenerNum = event.channel % 4
				listeners[listenerNum].CreateFallingKey(fall_speed)
			elif event.channel < 16: # for other types of note, first fake not
				print("fake note!")
		elif (event['subtype'] == MIDI_MESSAGE_NOTE_OFF): # note off
			pass
func lost():
	print("You lost!")
	midi_player.stop()
	midi_predictor.stop()
	gameLost = true
	get_tree().change_scene_to_file("res://menus/level_select.tscn")
	#add future lose logic here
func gameWon():
	PlayerData.updateValues(currentLevel,points)
	get_tree().change_scene_to_file("res://menus/level_select.tscn")
