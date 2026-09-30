extends Control

func _process(delta: float) -> void:
	$TextureRect.texture = Visuals.get_texture()
