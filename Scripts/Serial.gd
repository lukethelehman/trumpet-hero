extends Node

var manager: GdSerialManager

@onready var valve_input = get_parent().get_node("ValveInput")

	
func _ready():
	manager = GdSerialManager.new()
	manager.data_received.connect(_on_data)
	manager.port_disconnected.connect(_on_disconnect)

	if manager.open(
		"/dev/cu.usbmodem34B7DA6377182",
		9600,
		1000,
		GdSerialManager.MODE_LINE_BUFFERED
	):
		print("Connected to USB port")


func _process(_delta):
	manager.poll_events()


func _on_data(port: String, data: PackedByteArray):
	var message = data.get_string_from_utf8().strip_edges()

	if message.length() != 3:
		return

	if not message.is_valid_int():
		return

	var states = [
		int(message[0]),
		int(message[1]),
		int(message[2])
	]

	if states.any(func(state): return state != 0 and state != 1):
		return

	valve_input.set_valve_states(states)


func _on_disconnect(port: String):
	print("Lost connection to ", port)
