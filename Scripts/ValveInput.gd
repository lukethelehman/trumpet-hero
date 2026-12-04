extends AnimatedSprite2D

var valve_states = [0, 0, 0]

var perfect = false
var good = false
var okay = false
var current_note = null

@export var input = ""
@export var lane = 0

@onready var valve_sprites = [
	get_parent().get_node("valve1"),
	get_parent().get_node("valve2"),
	get_parent().get_node("valve3"),
]

var is_pressed = false




func _unhandled_input(event):
	var inputs = ["left", "up", "right"]
	var changed = false
	
	for i in range(3):
		if event.is_action_pressed(inputs[i]):
			valve_states[i] = 1
			_update_valve_visual(i,true)
			changed = true 
			
		elif event.is_action_released(inputs[i]):
			valve_states[i] = 0
			_update_valve_visual(i, false)
			changed = true
	if changed:
		_try_hit()
			


func _update_valve_visual(index, pressed):
	if pressed:
		valve_sprites[index].frame = 1
	else: 
		valve_sprites[index].frame = 0

func _try_hit():
	print("trying hit")
	if current_note == null:
		return
	if current_note.scored:
		return 

	
	if valve_states != current_note.expected_valves:
		return

	var points = 0
	
	if perfect:
		points = 3
	elif good:
		points = 2
	elif okay:
		points = 1
	
	if points > 0:
		get_parent().increment_score(points)
		current_note.destroy(points)
		current_note.scored = true
		_reset()
	
func set_valve_states(new_states):
	if valve_states == new_states:
		return

	valve_states = new_states

	for i in range(3):
		_update_valve_visual(i, valve_states[i] == 1)

	_try_hit()
func _on_PerfectArea_area_entered(area):
	print("PERFECT AREA DETECTED: ", area.name)
	if area.is_in_group("note"):
		perfect = true
		_try_hit()

func _on_PerfectArea_area_exited(area):
	if area.is_in_group("note"):
		perfect = false

func _on_GoodArea_area_entered(area):
	if area.is_in_group("note"):
		good = true
		_try_hit()

func _on_GoodArea_area_exited(area):
	if area.is_in_group("note"):
		good = false

func _on_OkayArea_area_entered(area):
	print("OKAY AREA DETECTED: ", area.name)
	if area.is_in_group("note"):
		okay = true
		current_note = area
		_try_hit()

func _on_OkayArea_area_exited(area):
	if area.is_in_group("note"):
		okay = false
		if current_note == area:
			current_note = null

func _reset():
	current_note = null
	perfect = false
	good = false
	okay = false
