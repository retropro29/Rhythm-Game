extends AnimatedSprite2D

@export var input = ""

var great_distance = 15.0
var good_distance = 30.0
var meh_distance = 50.0

var great = false
var good = false
var meh = false
var current_note = null

var distance = 0
var notes_in_area: Array = []

var debug = false

func _unhandled_input(event: InputEvent) -> void:
	print(notes_in_area)
	if event.is_action(input):
		if event.is_action_pressed(input, false):
			_find_closest_note()
			_check_note()
		if event.is_action_pressed(input):
			frame = 1
		elif event.is_action_released(input):
			frame = 0
			$PushTimer.start()

func _on_meh_area_entered(area):
	if area.is_in_group("note"):
		meh = true
		if not notes_in_area.has(area):
			notes_in_area.append(area)

func _on_meh_area_exited(area):
	if area.is_in_group("note"):
			meh = false
			notes_in_area.erase(area)

func _check_note():
	if current_note != null:
		var distance = abs(current_note.global_position.y - global_position.y)
		
		if distance <= great_distance:
			get_parent().increment_score(3)
			notes_in_area.erase(current_note)
			current_note.destroy(3)
			
		elif distance <= good_distance:
			get_parent().increment_score(2)
			notes_in_area.erase(current_note)
			current_note.destroy(2)
			
		elif distance <= meh_distance:
			get_parent().increment_score(1)
			notes_in_area.erase(current_note)
			current_note.destroy(1)
			
		else:
			get_parent().increment_score(0)
	else:
		get_parent().increment_score(0)
	
	_reset()
	
	if debug:
		print("Selected note: ", current_note.name)
		print("Distance: ", distance)
		print("Notes in area: ", notes_in_area.size())

func _find_closest_note():
	var closest_note = null
	var closest_distance = INF
	
	for note in notes_in_area:
		if not is_instance_valid(note):
			continue
		
		distance = abs(note.global_position.y - global_position.y)
		
		if distance < closest_distance:
			closest_distance = distance
			closest_note = note
			
	current_note = closest_note

func _reset():
	current_note = null
	great = false
	good = false
	meh = false
