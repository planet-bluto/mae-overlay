extends Node

enum SOURCE_TYPES {
	NDI,
	#WINDOW,
}

const text_source_prefabs = {
	SOURCE_TYPES.NDI: preload("res://prefabs/ndi_texture_source.tscn"),
	#SOURCE_TYPES.WINDOW: preload("res://prefabs/window_texture_source.tscn"),
}

var iter = 0
var _sources = {}
var _users = {}

func get_source_texture(type: SOURCE_TYPES, src_name: String, user: String = "DEFAULT") -> ViewportTexture:
	var this_iter = iter
	var sources: Array = await Utils.get_sources(type)
	print("sources: ")
	
	var text_source_inst: ViewportTextureSource = _sources.get([type, src_name])
	
	var idx = sources.find_custom(func(stream):
		var stream_name = stream
		if (typeof(stream) != TYPE_STRING):
			stream_name = stream.name
			
		print(stream_name)
		return stream_name == src_name)
	
	print("idx: ", idx)
	
	if (idx == -1):
		if (_sources.has([type, src_name])): _free_source(type, src_name)
		return null
	elif not _sources.has(src_name):
		text_source_inst = text_source_prefabs[type].instantiate()
		text_source_inst.stream = sources[idx]
		add_child(text_source_inst)
		_sources.set([type, src_name], text_source_inst)
	
	_users.set(user, text_source_inst)
	#text_source_inst.set_low_bandwidth(low_bandwidth)
	
	return text_source_inst.texture

func is_source_active(type: SOURCE_TYPES, src_name: String) -> bool:
	return _sources.has([type, src_name])

func _free_source(type: SOURCE_TYPES, src_name: String):
	_sources.get([type, src_name]).queue_free()
	_sources.erase([type, src_name])

func free_user(user: String = ""):
	var text_source_inst = _users.get(user)
	_users.erase(user)
	
	if (text_source_inst != null) and not _users.values().has(text_source_inst):
		_free_source(text_source_inst.key[0], text_source_inst.key[1])
