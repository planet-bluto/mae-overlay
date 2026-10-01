extends Node

func popup(popup_prefab: PackedScene):
	var popup: EasyPopup = popup_prefab.instantiate()
	add_child(popup)
	
	var results = await popup.on_submitted
	popup.queue_free()
	
	return results
