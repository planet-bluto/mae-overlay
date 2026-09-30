@tool
extends Node3D

@onready var POSES = $ineedfoodandiwantfood_v29/POSES

@export_enum("standing", "sitting") var current_pose = "standing"

func _ready() -> void:
	SceneManager.scene_changed_visibly.connect(func(old, new): current_pose = new.mae_pose)

func _process(delta: float) -> void:
	POSES.current_animation = "%s_pose" % current_pose
