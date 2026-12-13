extends Node
var levels = { #contains score need to unlock, unlocked, and highscore
"1" : [0, true, -1], 
"2": [0, true, -1], 
"3": [20000, false, -1],
"4": [50000, false, -1],
"5": [60000, false, -1],
"6": [70000, false, -1],
"7": [80000, false, -1],
"9": [90000, false, -1],
"10": [100000, false, -1],
"11": [150000, false, -1]
}
var currentLevel = 0

func updateValues(thisLevel, score):
	#update thislevesl high score
	print(thisLevel)
	if levels[thisLevel][2] < score:
		print("high score updated to " + str(score))
		levels[thisLevel][2] = score
	#check if next level can be unlocked
	var index = int(thisLevel)
	var nextLevel = levels[str(index+1)]
	if nextLevel[1] == false:
		if score >= nextLevel[0]:
			nextLevel[1] = true
			print("next level unlocked")
		else:
			print("next level not unlocked")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
