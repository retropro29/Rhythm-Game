extends AudioStreamPlayer

@export var bpm: = 100
@export var measures: = 4

signal spawn_note(quantity)
signal game_end()


#Tracks beat + song pos
var song_position = 0.0
var song_position_in_beats = 1
var sec_per_beat =  60.0/bpm
var last_reported_beat = 0
var beats_before_start = 0
var measure = 1

var closest = 0
var time_off_beat = 0.0

var spawn_1_beat = 0
var spawn_2_beat = 0
var spawn_3_beat = 1
var spawn_4_beat = 0
var spawn_5_beat = 0
var spawn_6_beat = 0
var spawn_7_beat = 0
var spawn_8_beat = 0

func _ready() -> void:
	sec_per_beat = 60.0/bpm/2

func _physics_process(_delta) -> void:
	if playing:
		song_position = get_playback_position() + AudioServer.get_time_since_last_mix()
		song_position -= AudioServer.get_output_latency()
		song_position_in_beats = int(floor(song_position/sec_per_beat)) + beats_before_start
		_report_beat()
	else:
		print(song_position_in_beats)

func _report_beat():
	if last_reported_beat < song_position_in_beats:
		if measure > measures:
			measure = 1
		_on_Conductor_measure()
		_on_Conductor_beat()
		last_reported_beat = song_position_in_beats
		measure += 1

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action("getTime"):
		print(song_position_in_beats)

func play_with_beat_offsett(num):
	beats_before_start = num
	$StartTimer.wait_time = sec_per_beat
	$StartTimer.start()

func closest_beat(nth):
	closest = int(round((song_position/sec_per_beat) /nth)*nth)
	time_off_beat = abs(closest * sec_per_beat - song_position)
	return Vector2(closest, time_off_beat)

func play_from_beat(beat, offset):
	play()
	seek(beat * sec_per_beat)
	beats_before_start = offset
	measure = beat % measures

func _on_StartTimer_timeout():
	if song_position_in_beats < beats_before_start:
		$StartTimer.start()
	elif song_position_in_beats == beats_before_start -1:
		$StartTimer.wait_time -= AudioServer.get_time_to_next_mix() + AudioServer.get_output_latency()
		$StartTimer.start()
	else:
		play()
		$StartTimer.stop()
	_report_beat()

#Timing for notes
func _on_Conductor_measure():
	if measure == 1:
		emit_signal("spawn_note", spawn_1_beat)
	elif measure == 2:
		emit_signal("spawn_note", spawn_2_beat)
	elif measure == 3:
		emit_signal("spawn_note", spawn_3_beat)
	elif measure == 4:
		emit_signal("spawn_note", spawn_4_beat)
	elif measure == 5:
		emit_signal("spawn_note", spawn_5_beat)
	elif measure == 6:
		emit_signal("spawn_note", spawn_6_beat)
	elif measure == 7:
		emit_signal("spawn_note", spawn_7_beat)
	elif measure == 8:
		emit_signal("spawn_note", spawn_8_beat)

func _on_Conductor_beat():
	if song_position_in_beats > 36:
		spawn_1_beat = 0
		spawn_2_beat = 0
		spawn_3_beat = 0
		spawn_4_beat = 2
		spawn_5_beat = 0
		spawn_6_beat = 0
		spawn_7_beat = 0
		spawn_8_beat = 2
	if song_position_in_beats > 70:
		spawn_1_beat = 1
		spawn_2_beat = 0
		spawn_3_beat = 1
		spawn_4_beat = 1
		spawn_5_beat = 1
		spawn_6_beat = 0
		spawn_7_beat = 1
		spawn_8_beat = 0
	if song_position_in_beats > 102:
		spawn_1_beat = 1
		spawn_2_beat = 1
		spawn_3_beat = 1
		spawn_4_beat = 1
		spawn_5_beat = 0
		spawn_6_beat = 0
		spawn_7_beat = 1
		spawn_8_beat = 2
	if song_position_in_beats > 104:
		spawn_1_beat = 1
		spawn_2_beat = 0
		spawn_3_beat = 2
		spawn_4_beat = 0
		spawn_5_beat = 1
		spawn_6_beat = 1
		spawn_7_beat = 2
		spawn_8_beat = 0
	if song_position_in_beats > 134:
		spawn_1_beat = 1
		spawn_2_beat = 0
		spawn_3_beat = 1
		spawn_4_beat = 2
		spawn_5_beat = 1
		spawn_6_beat = 0
		spawn_7_beat = 1
		spawn_8_beat = 2
	if song_position_in_beats > 170:
		spawn_1_beat = 0
		spawn_2_beat = 1
		spawn_3_beat = 0
		spawn_4_beat = 0
		spawn_5_beat = 0
		spawn_6_beat = 1
		spawn_7_beat = 0
		spawn_8_beat = 0
	if song_position_in_beats >= 204:
		emit_signal("game_end")
