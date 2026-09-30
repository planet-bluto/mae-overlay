extends Control

@onready var capture: WindowCapture = $WindowCapture
@onready var text_rect: TextureRect = $TextureRect

func _process(_delta: float) -> void:
	if capture and capture.capture_frame():
		text_rect.texture = capture.get_texture()
