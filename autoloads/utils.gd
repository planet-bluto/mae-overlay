extends Node

func get_ndi_sources():
	var finder = NDIFinder.new()
	add_child(finder)

	var sources = finder.get_sources()
	if (sources.size() == 0): await finder.sources_changed
	sources = finder.get_sources()
	
	return sources

func get_window_sources():
	var window_names: Array = await Socket.sendWithAck("get_windows")
	
	print("window_names: ", window_names)
	
	return window_names

func get_sources(type: ViewportManager.SOURCE_TYPES):
	match type:
		ViewportManager.SOURCE_TYPES.NDI:
			return await get_ndi_sources()
		#ViewportManager.SOURCE_TYPES.WINDOW:
			#return await get_window_sources()
