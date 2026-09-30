extends Node

#-------------------------------------------------#

const WS_SERVER = "ws://127.0.0.1:3663"

#-------------------------------------------------#

signal on_connected()
signal on_disconnected()

#-------------------------------------------------#

var _socket_peer = WebSocketPeer.new()
var connected = false

#-------------------------------------------------#

func _ready():
	_socket_peer.connect_to_url(WS_SERVER)

var connect_timer = 0
func _process(delta):
	_socket_peer.poll()
	var state = _socket_peer.get_ready_state()
	
	match state:
		WebSocketPeer.STATE_CLOSING:
			connected = false
		WebSocketPeer.STATE_CLOSED:
			connected = false
			_socket_peer.connect_to_url(WS_SERVER)
		WebSocketPeer.STATE_OPEN:
			if (!connected):
				connected = true
				#print("Connected!")
			while _socket_peer.get_available_packet_count():
				var msg = _socket_peer.get_packet().get_string_from_utf8()
				var data: Dictionary = JSON.parse_string(msg)
				
				#print("[WS] ", data)
				
				if (has_user_signal(data.type)):
					emit_signal.callv([data.type] + data.args)
				if (has_user_signal("any")):
					emit_signal.callv(["any", data.type] + data.args)
	
	if (connected):
		if (connect_timer < 0):
			connect_timer = 1
			on_connected.emit()
			print("Connected!")
		else: 
			connect_timer += 1
	else:
		if (connect_timer > 0):
			connect_timer = -1
			print("Disconnected!")
			on_disconnected.emit()
		else: 
			connect_timer -= 1
	

func on(type, callable):
	if (not has_user_signal(type)): add_user_signal(type)
	
	connect(type, callable)

func onAny(callable):
	if (not has_user_signal("any")): add_user_signal("any")
	
	connect("any", callable)

var call_id = 0

func send(type, args = []):
	var this_call_id = call_id
	call_id += 1
	
	var msg = JSON.stringify({
		"type": type,
		"call_id": this_call_id,
		"args": args,
	})
	
	
	
	#print("sending...", msg)
	_socket_peer.send_text(msg)
	
	return this_call_id

func sendWithAck(type, args = []):
	var call_id = send(type, args)
	var response_signal_name = "response_" + str(call_id)
	
	add_user_signal( response_signal_name )
	
	var returned = await Signal(self, response_signal_name)
	
	return returned
