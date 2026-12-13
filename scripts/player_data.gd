extends Node
var levels = { #contains score need to unlock, unlocked, and highscore
"1" : [0, true, -1], 
"2": [0, true, -1], 
"3": [1000, false, -1],
"4": [4000, false, -1],
"5": [9000, false, -1],
"6": [15000, false, -1],
"7": [20000, false, -1],
"9": [30000, false, -1],
"10": [50000, false, -1],
"11": [100000, false, -1]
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
