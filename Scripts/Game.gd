extends Node2D

var score = 0
var combo = 0

var max_combo = 0
var great = 0
var good = 0
var okay = 0
var missed = 0

var bpm = 185

var song_position = 0.0
var song_position_in_beats = 0
var last_spawned_beat = 0
var sec_per_beat = 60.0 / bpm

var spawn_1_beat = 0
var v1
var v2
var v3

var lane = 0
var rand = 0
var note = load("res://Scenes/Note.tscn")
var instance
var chart

var countdown_beats = 8
var countdown_duration = 0
var game_time = 0
var song_started = false

var chart_index = 0
var travel_time = 2.0

func _ready():
	countdown_duration = countdown_beats * $Conductor.sec_per_beat
	game_time = - countdown_duration 
	$Conductor.play_with_beat_offset(countdown_beats)
	
	var file = "res://charts/st-thomas.json"
	var chart_as_text = FileAccess.get_file_as_string(file)
	chart = JSON.parse_string(chart_as_text)
	

func _process(_delta):
	if not song_started:
		game_time += _delta
		
		if game_time >= 0.0:
			game_time = 0.0
			song_started = true
			
	else:
		game_time = $Conductor.song_position

	while chart_index < chart.size():
		var entry = chart[chart_index]
		
		var target_time = (entry["beat"] - 1) * $Conductor.sec_per_beat
		var spawn_time = target_time - travel_time

		if game_time >= spawn_time:
				_spawn_note(entry["valves"])
				chart_index += 1
		else:
			break


func _input(event):
	if event.is_action("escape"):
		if get_tree().change_scene_to_file("res://Scenes/Menu.tscn") != OK:
			print("Error changing scene to Menu")

func _spawn_note(valves):
	var instance = note.instantiate()
	instance.initialize(valves)
	add_child(instance)

func increment_score(by):
	if by > 0:
		combo += 1
	else:
		combo = 0

	if by == 3:
		great += 1
	elif by == 2:
		good += 1
	elif by == 1:
		okay += 1
	else:
		missed += 1

	score += by * combo
	$Label.text = str(score)
	if combo > 0:
		$Combo.text = str(combo) + " combo!"
		if combo > max_combo:
			max_combo = combo
	else:
		$Combo.text = ""


func reset_combo():
	combo = 0
	$Combo.text = ""
