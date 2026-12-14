extends Sprite2D
@export var falling_key = preload("res://objects/falling_key.tscn")
@export var key_name: String = ""
@onready var game_level: Node2D = $".."
@export var listenerNum: int
@onready var hit_area: Area2D = $HitArea

var firstNoteTimer #only used for early first note inputs
var falling_key_queue = []
var accuracies = {"Miss" = -500, "Decent" = 20, "Good" = 50, "Great" = 100, "Perfect" = 150}
var areasInside = {"Perfect" = false, "Great" = false, "Good" = false, "Decent" = false}

func _ready() -> void:
	firstNoteTimer = Timer.new()
	firstNoteTimer.wait_time = game_level.fallTime
	firstNoteTimer.one_shot = true
	firstNoteTimer.autostart = true
	add_child(firstNoteTimer)
#Note inputs
func _process(delta: float) -> void:
	if Input.is_action_just_pressed(key_name) and falling_key_queue.size() > 0 and game_level.gameLost == false:
		var bestArea
		for area in areasInside:
			if areasInside[area] == true:
				bestArea = area
				$hitfx.global_position.y = falling_key_queue.front().global_position.y
				$hitfx.play("hit")
				var key_to_pop = falling_key_queue.pop_front()
				key_to_pop.queue_free()
				game_level.combo += 1
				game_level.updateStats()
				game_level.music_box.play("crank")
				game_level.points += accuracies[bestArea] * clamp(game_level.point_multiplier / 2, 1, 5)
				break
		if bestArea == null:
			bestArea = "Miss"
			game_level.combo = 0
			game_level.music_box.pause()
			game_level.updateStats()
			falling_key_queue.front().miss()
			var missPenalty = -500
			if game_level.points > 10000:
				missPenalty = -1000
			if game_level.points > 100000:
				missPenalty = -10000
			game_level.points += missPenalty
func CreateFallingKey(fspeed):
	var fk_inst = falling_key.instantiate()
	fk_inst.fall_speed = fspeed
	fk_inst.keyListener = self
	get_tree().get_root().call_deferred("add_child",fk_inst)
	fk_inst.Setup(position.x, frame + 12)
	
	falling_key_queue.push_back(fk_inst)

func _on_hit_area_area_entered(area: Area2D) -> void:
	for name in areasInside:
		if name == area.name:
			areasInside[name] = true

func _on_hit_area_area_exited(area: Area2D) -> void:
	for name in areasInside:
		if name == area.name:
			areasInside[name] = false
