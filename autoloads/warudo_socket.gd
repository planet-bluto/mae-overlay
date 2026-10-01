extends Node

#-------------------------------------------------#

const WS_SERVER = "ws://127.0.0.1:19190"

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
				# ...
	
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

func send(msg: String = ""):
	_socket_peer.send_text(msg)
