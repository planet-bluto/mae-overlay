extends Node

signal scene_changed(prev_scene, new_scene)
signal scene_changed_visibly(prev_scene, new_scene)

class Scene:
	var id: String
	var name: String
	var mae_pose: String
	var has_chat: bool
	func _init(id, name, mae_pose = "standing", has_chat = true):
		self.id = id
		self.name = name
		self.mae_pose = mae_pose
		self.has_chat = has_chat

var SCENES = [
	Scene.new("sewer_sitting", "Sewer - Sitting (TV Focus)", "sitting"),
	Scene.new("sewer_standing", "Sewer - Standing (Chat & Shelf)", "standing", false),
	Scene.new("sewer_topview", "Sewer - TopView"),
	Scene.new("room_standing", "Room - Standing"),
	Scene.new("room_sitting", "Room - Sitting (TV Focus)", "sitting", false),
	Scene.new("room_laptop", "Room - Laptop (Art Showcase)", "sitting"),
	Scene.new("brb", "BRB"),
	Scene.new("loading", "Loading Screen"),
]

var _current_scene_idx = 2
var current_scene_idx:
	get:
		return _current_scene_idx
	set(val):
		swap(val)
var current_scene:
	get:
		return SCENES[current_scene_idx]

@onready var TRANSITIONS: AnimationPlayer = get_tree().get_first_node_in_group("transition_player")
@onready var SCREENSPACE_TRANSITIONS: AnimationPlayer = get_tree().get_first_node_in_group("screenspace_transitions")
@onready var SCREENSPACE_CHAT: Control = get_tree().get_first_node_in_group("screenspace_chat")

func _ready() -> void:
	scene_changed.connect(_handle_scene_swap_transitions)

func swap(new_scene_idx):
	var prev_scene = current_scene
	if is_nan(new_scene_idx) or new_scene_idx < 0 or new_scene_idx > SCENES.size()-1: return
	
	_current_scene_idx = new_scene_idx
	
	scene_changed.emit(prev_scene, current_scene)

func _input(event: InputEvent) -> void:
	if (event is InputEventKey and event.is_pressed()):
		var attempting_idx = int(OS.get_keycode_string(event.keycode)) - 1
		print("TRANSITIONS: ", attempting_idx)
		
		swap(attempting_idx)

var iter = 0
func _handle_scene_swap_transitions(prev_scene: Scene, new_scene: Scene):
		iter += 1
		var this_iter = iter
		print('prev_scene.name + "_out": ', prev_scene.id + "_out")
		#TRANSITIONS.stop()
		TRANSITIONS.play_with_capture(prev_scene.id + "_out")
		SCREENSPACE_TRANSITIONS.play_with_capture("out")
		await get_tree().create_timer(0.9).timeout
		WarudoSocket.send(new_scene.mae_pose)
		scene_changed_visibly.emit(prev_scene, new_scene)
		SCREENSPACE_CHAT.visible = new_scene.has_chat
		print('new_scene.name + "_in": ', new_scene.id + "_in")
		if (iter == this_iter):
			#TRANSITIONS.stop()
			TRANSITIONS.play_with_capture(new_scene.id + "_in")
			SCREENSPACE_TRANSITIONS.play_with_capture("in")
