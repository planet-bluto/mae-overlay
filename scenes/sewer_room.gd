extends Node

const skeleton_prefab = preload("res://prefabs/didyouseethat.tscn")

func _ready() -> void:
	print("twin")
	Socket.onAny(_socket_event)
	Socket.on_connected.connect(_get_windows)
	
	RedeemManager.on("noticing", _noticing)

func _get_windows():
	var windows = await Socket.sendWithAck("get_windows")
	#print("windows: ", windows)

func _socket_event(type: String, ...args):
	print(type, args)


var frame := 0.0
func _process(delta: float) -> void:
	#WindowTexture.window_title = window_title
	
	$CamRig/Cam.v_offset = sin(frame / 200.0) * 0.05
	$CamRig/Cam.h_offset = cos(frame / 120.0) * 0.03
	
	frame += 1

func _noticing(event: RedeemEvent):
	var skeleton = skeleton_prefab.instantiate()
	$RUNNERS.add_child(skeleton)
