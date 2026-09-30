@tool

extends Node
class_name MaeTransforms

@export var transform_id = "sewer_standing"
@export var mae_path: NodePath

func _ready() -> void:
	SceneManager.scene_changed_visibly.connect(func(old, new): transform_id = new.id)

func _process(delta: float) -> void:
	var mae: Node3D = get_node_or_null(mae_path)
	if (mae == null): return
	#print("Hi Mae!", mae)
	
	var transform_marker: Marker3D = get_node_or_null(transform_id)
	if (transform_marker == null):
		mae.visible = false
		return
	
	mae.visible = true
	#print("Hi Marker", transform_marker)
	
	mae.transform = transform_marker.transform
