extends Area2D

const TARGET_Y = 164
const SPAWN_Y = -16
const DIST_TO_TARGET = TARGET_Y - SPAWN_Y

const LEFT_LANE_SPAWN = Vector2(120, SPAWN_Y)
const CENTRE_LANE_SPAWN = Vector2(160, SPAWN_Y)
const RIGHT_LANE_SPAWN = Vector2(200, SPAWN_Y)

var expected_valves = [0,0,0]
var scored = false

var speed = 0
var hit = false


func _ready():
	pass

func _physics_process(delta):
	if !hit:
		position.y += speed * delta
		if position.y > 150 and position.y < 180:
			print("note y=", position.y, " global=", global_position,
				" overlaps=", get_overlapping_areas(),
				" shape=", $CollisionShape2D.shape, " disabled=", $CollisionShape2D.disabled)
		if position.y > 200:
			queue_free()
			get_parent().reset_combo()
	else:
		$Node2D.position.y -= speed * delta
	#if !hit:
		#position.y += speed * delta
		#if position.y > 200:
			#queue_free()
			#get_parent().reset_combo()
	#else:
		#$Node2D.position.y -= speed * delta


func initialize(valves):
	expected_valves = [
	int(valves[0]),
	int(valves[1]),
	int(valves[2])
]
	position = Vector2(160, SPAWN_Y)
	speed = DIST_TO_TARGET / 2.0
	
	$valve1.visible = valves[0] == 1
	$valve2.visible = valves[1] == 1
	$valve3.visible = valves[2] == 1


func destroy(score):
	$CPUParticles2D.emitting = true
	$valve1.visible = false
	$valve2.visible = false
	$valve3.visible = false
	
	$Timer.start()
	hit = true
	if score == 3:
		$Node2D/Label.text = "GREAT"
		$Node2D/Label.modulate = Color("f6d6bd")
	elif score == 2:
		$Node2D/Label.text = "GOOD"
		$Node2D/Label.modulate = Color("c3a38a")
	elif score == 1:
		$Node2D/Label.text = "OKAY"
		$Node2D/Label.modulate = Color("997577")


func _on_Timer_timeout():
	queue_free()
