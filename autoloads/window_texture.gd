extends Node

signal window_changed(old_title: String, new_title: String)
#signal texture_loaded()
signal monitor_changed(monitor: Monitor)

@onready var CAPTURE: WindowCapture = $WindowCapture
@onready var TEXTURE_RECT: TextureRect = $SubViewport/TextureRect

#@export var window_title := ""
var current_monitor: Monitor

@onready var texture = $SubViewport.get_texture()

func _ready() -> void:
	monitor_changed.connect(func(new): current_monitor = new)
	_update()

func _process(delta: float) -> void:
	_update()

func _update():
	var pending_change = null
	
	if (current_monitor == null): return
	
	if (CAPTURE.window_title != current_monitor.target_window_title):
		pending_change = CAPTURE.window_title
		CAPTURE.window_title = current_monitor.target_window_title
	
	if CAPTURE and CAPTURE.capture_frame():
		var pending_texture = CAPTURE.get_texture() 
		if (TEXTURE_RECT.texture != pending_texture):
			TEXTURE_RECT.texture = pending_texture
			#texture_loaded.emit()
	
	if (pending_change != null):
		window_changed.emit(pending_change, current_monitor.target_window_title)
