@tool
class_name VmcFaceAnimation
extends AnimationTree

## Enable or disable face tracking
@export var listen_to_vmc : bool = true
## Rest position animation name
@export var reset_name = "RESET"

var animation_names = PackedStringArray([])

var node_group_height = 400
var node_group_width = 400
var node_group_padding = 50

var vmc_remap = { #This was added by me because I realized vmc sender/animations are labeled differently, weird right
	"LookUp": "lookDownRaw",
	"LookDown": "lookUpRaw",
	"LookLeft": "lookLeftRaw",
	"LookRight": "lookRightRaw",
	"Blink_L": "blinkLeft",
	"Blink_R": "blinkRight",
	"Blink": "blink",
	"A": "aa",
	"I": "ih",
	"U": "ou",
	"E": "ee",
	"O": "oh",
	"Joy": "happy",
	"Angry": "angry",
	"Sorrow": "sad",
	"Fun": "relaxed",
	"Surprised": "Surprised",
	"Extra": "Extra",
	"Brows up": "BrowUp", #FIXED THE VMC SO IT WORKS WITH THIS, basically add blend proxys called "Browup and browdown" and they add a point to animationplayer that changes the blendshape values of it in face
	"Brows down": "BrowDown"
}
func set_animation(animation_name: String, value: float):
	#print("animation_name: ", animation_name)
	#print("value: ", value)
	#print("")
	var mapped = vmc_remap.get(animation_name, animation_name)
	if animation_names.find(mapped) != -1:
		if listen_to_vmc:
			set("parameters/" + mapped + "/add_amount", value)
	#else:
		#print("Unable to find: ", animation_name, " (mapped: ", mapped, ")")
	
	
func reset_all_animations():
	# Reset all animations to 0.0
	for anim_name in animation_names:
		set_animation(anim_name, 0.0)

func _anim_player_has_updated() -> bool:
	# Checks if the node tree matches the anim player
	if !anim_player:
		return true # Assume that no AnimationPlayer is an update
	
	var animation_player = get_node(anim_player)
	if !animation_player:
		return true # Not existing would be an update
	var animation_list = animation_player.get_animation_list()
	# TODO: Don't trust animation_names to be acurate, check the actual nodes
	return animation_list != animation_names


func _clear_animation_tree():
	tree_root = AnimationNodeBlendTree.new()

	
func _build_animation_tree():
	var animation_player = get_node(anim_player)
	if !animation_player:
		print("Animation Player Not Found")
		return
	
	# Add the RESET node
	var reset_node = AnimationNodeAnimation.new()
	reset_node.set_animation(reset_name)
	tree_root.add_node(reset_name, reset_node, Vector2(0, 0))
	
	# Add each node
	var indent = 0
	var last_link_name = reset_name
	animation_names = animation_player.get_animation_list()
	for anim_name in animation_names:
		if anim_name == reset_name:
			# Don't need to merge RESET with RESET
			continue
		# Add animation node
		var anim_node = AnimationNodeAnimation.new()
		var anim_node_name = anim_name + " Animation"
		anim_node.set_animation(anim_name)
		tree_root.add_node(anim_node_name, anim_node, Vector2(indent * node_group_width, node_group_height))
		
		# Add Add2 node
		indent += 1
		var add2_node = AnimationNodeAdd2.new()
		var add2_node_name = anim_name
		tree_root.add_node(add2_node_name, add2_node, Vector2(indent * node_group_width, 0))
		tree_root.connect_node(add2_node_name, 0, last_link_name)
		tree_root.connect_node(add2_node_name, 1, anim_node_name)
		last_link_name = add2_node_name
		
	# Move the output node and connect it
	tree_root.set("nodes/output/position", Vector2((indent + 1) * node_group_width, 0))
	tree_root.connect_node("output", 0, last_link_name)

func _rebuild():
	_clear_animation_tree()
	if anim_player:
		# Could still be empty if there was no AnimationPlayer as a child
		_build_animation_tree()

# Called when the node enters the scene tree for the first time.
func _ready():
	if Engine.is_editor_hint():
		if !tree_root || tree_root == null:
			tree_root = AnimationNodeBlendTree.new()
	# Populate animation_names from the actual player at runtime
	if anim_player:
		var ap = get_node(anim_player)
		if ap:
			animation_names = ap.get_animation_list()
	connect("animation_player_changed", _rebuild)
	VmcPlugin.face_animation_osc.connect(Callable(self, "set_animation"))
	
