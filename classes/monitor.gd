extends MeshInstance3D
class_name Monitor

@export var target_window_title = ""
@export var id = ""

@export var active_scenes: Array[String] = []

var _current = false
var current:
	get:
		return _current
	set(val):
		if (val == true):
			
			WindowTexture.monitor_changed.emit(self)

func _ready() -> void:
	WindowTexture.monitor_changed.connect(func(new): _current = (new == self))
	SceneManager.scene_changed_visibly.connect(func(old: SceneManager.Scene, new: SceneManager.Scene): 
		current = (active_scenes.has(new.id))
	)

func _process(delta: float) -> void:
	var material: StandardMaterial3D = get_surface_override_material(1)
	material.albedo_texture = (WindowTexture.texture if current else StaticTexture.texture)
