extends Node2D

var song_position = 0.0
var song_position_in_beats = 0

var score = 0
var combo = 0
var max_combo = 0

var great = 0
var good = 0
var meh = 0
var missed = 0

var lane = 0
var rand = 0
var note = load("res://Scenes/note.tscn")
var instance

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	$Conductor.play_from_beat(0,8)
	$Conductor.spawn_note.connect(_spawn_notes)
	$Conductor.game_end.connect(_end_screen)


func _input(event):
	if event.is_action("escape"):
		if get_tree().change_scene("") != OK:
			print("Error changing scenes")

func _end_screen():
	print("song over")
	Global.set_score(score)
	Global.combo = max_combo
	Global.great = great
	Global.good = good
	Global.meh = meh
	Global.missed = missed
	if get_tree().change_scene_to_file("res://Scenes/end_screen.tscn") != OK:
		print("Error changing scenes")

func _spawn_notes(to_spawn):
	if to_spawn > 0:
		lane = randi() % 3 + 1
		instance = note.instantiate()
		instance.initialize(lane)
		add_child(instance)
		
	if to_spawn > 1:
		while true:
			rand = randi() % 3 + 1
			if lane != rand:
				break
		
		lane = rand
		instance = note.instantiate()
		instance.initialize(lane)
		add_child(instance)

func increment_score(num):
	if num > 0:
		combo += 1
	else:
		combo = 0
	
	if num == 3:
		great += 1
	elif num == 2:
		good += 1
	elif num == 1:
		meh += 1
	else:
		missed += 1
	
	score += num * combo
	$Label.text = str(score)
	if combo > max_combo:
		max_combo  = combo
		
	if combo > 5:
		$ComboText.text = str(combo) + " combo!"
	elif combo > 2:
		$ComboText.text = str(combo) + " combo"
	else:
		$ComboText.text = ""

func reset_combo():
	combo = 0
	$ComboText.text = ""
