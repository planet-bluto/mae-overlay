extends Node
class_name ViewportTextureSource

@onready var VIEWPORT: SubViewport = $SubViewport

@onready var texture: ViewportTexture = VIEWPORT.get_texture()
var stream
