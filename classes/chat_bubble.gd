extends Node
class_name ChatBubble

signal on_setup()

const emote_loading_tex = preload("res://sprites/emote_loading.gif")

const badge_container_script = preload("res://classes/badge_container.gd")


var _msg: Dictionary = {}

#var badges: Array = []

@export var HEADER_NODES: Array[NodePath]
@export var BADGE_CONTAINER_NODES: Array[NodePath]
@export var CONTENT_NODES: Array[NodePath]

@export var EMOTE_SIZE = 42

@onready var _key_to_node_paths: Dictionary[String, Array] = {
	"header": HEADER_NODES,
	"badge_cont": BADGE_CONTAINER_NODES,
	"content": CONTENT_NODES,
}
var pseudo_node_groups: Dictionary[String, PseudoNodeGroup] = {}
func _ready() -> void:
	for pseudo_node_group_id in _key_to_node_paths:
		pseudo_node_groups[pseudo_node_group_id] = PseudoNodeGroup.new()
		var pseudo_node_group = pseudo_node_groups[pseudo_node_group_id]
		
		pseudo_node_group.resource_local_to_scene = true
		pseudo_node_group.paths = (_key_to_node_paths[pseudo_node_group_id] as Array[NodePath])
		
		for path in pseudo_node_group.paths:
			var node = get_node_or_null(path)
			if (node): pseudo_node_group.nodes.append(node)
	
	on_setup.emit()

func _iter_setter(pseudo_node_group_id: String, index: String, val: Variant):
	var pseudo_node_group: PseudoNodeGroup = pseudo_node_groups[pseudo_node_group_id]
	for node in pseudo_node_group.nodes: node.set_indexed(index, val)

func _iter_func_call(pseudo_node_group_id: String, index: String, args: Array):
	if (not pseudo_node_groups.has(pseudo_node_group_id)): return
	var pseudo_node_group: PseudoNodeGroup = pseudo_node_groups[pseudo_node_group_id]
	for node in pseudo_node_group.nodes: (node.get_indexed(index) as Callable).callv(args)

func set_header(str: String): _iter_setter("header", "text", str)
func set_header_color(color: Color): _iter_setter("header", "modulate", color)

func append_text(str: String): _iter_func_call("content", "append_text", [str])
#func add_image(image: Texture2D, width: int = 0, height: int = 0, color: Color = Color.WHITE, inline_align: InlineAlignment = InlineAlignment.INLINE_ALIGNMENT_CENTER, region: Rect2 = Rect2(0, 0, 0, 0), key: Variant = null, pad: bool = false, tooltip: String = "", width_in_percent: bool = false, height_in_percent: bool = false, alt_text: String = ""): pass
func add_image(...args: Array): _iter_func_call("content", "add_image", args)
func update_image(...args: Array): _iter_func_call("content", "update_image", args)

func append_badge(tex: Texture2D): _iter_func_call("badge_cont", "add_badge", [tex])
func update_badge(idx: int, tex: Texture2D): _iter_func_call("badge_cont", "update_badge", [idx, tex])

func _handle_fetch(fetch_info: Dictionary):
	#print("fetch_info: ", fetch_info)
	var tex: Texture
	if (fetch_info.animated):
		tex = await HTTP.fetch_animated("user://emotes/%s/%s.%s" % [fetch_info.platform, fetch_info.key.uri_encode(), fetch_info.format], fetch_info.src)
	else:
		tex = await HTTP.fetch_static("user://emotes/%s/%s.%s" % [fetch_info.platform, fetch_info.key.uri_encode(), fetch_info.format], fetch_info.src)
		
	update_image(fetch_info.key, RichTextLabel.UPDATE_TEXTURE, tex)

func _handle_badge_fetch(idx: int, uri: String):
	var badge_tex = await HTTP._tex_load(uri, true)
	update_badge(idx, badge_tex)

func craft(message: Dictionary):
	#print("emote_loading_tex: ", emote_loading_tex, emote_loading_tex is Texture2D)
	
	_msg = message
	
	await on_setup
	
	#_iter_func_call("badge_cont", "set_script", [badge_container_script]) okay just attach the script bro
	
	_iter_setter("content", "text", "")
	_iter_setter("header", "text", "")
	
	set_header(message.header)
	set_header_color(message.style.header_color)
	
	var badge_idx = 0
	for badge_uri in message.badges:
		#var badge_tex = await _tex_load(badge_uri)
		append_badge(emote_loading_tex)
		_handle_badge_fetch(badge_idx, badge_uri)
		badge_idx += 1
	
	var fetches = []
	for bit in message.extra.text_bits:
		#print("bit: ", bit)
		match typeof(bit):
			TYPE_STRING:
				#print("HELLO??", chat_bubble.CONTENT_NODE)
				append_text(bit)
			TYPE_DICTIONARY:
				if ((bit as Dictionary).has("key")):
					var key = bit.key
					var fetch_info = bit
					add_image(emote_loading_tex, EMOTE_SIZE, EMOTE_SIZE, Color.WHITE, 5, Rect2(0, 0, 0, 0), key)
				
					fetches.append(fetch_info)
				else:
					append_text(bit.bbcode)
		
	for fetch_info in fetches: _handle_fetch(fetch_info)
