@tool
extends ChatBox

func _process(delta: float) -> void:
	for child_idx in get_child_count():
		var rev_child_idx = get_child_count() - child_idx - 1
		var child = get_child(child_idx)
		child.position = Vector2.ZERO
		var offset: Control = child.get_node("InnerTransform/Offset")
		
		var t = (float(rev_child_idx) / 4)
		var target_pos = Vector2(rev_child_idx * 0, rev_child_idx * 270)
		var target_scale = Vector2(lerp(1.0, 0.8, t), lerp(1.0, 0.8, t))
		
		#print("target_pos: ", target_pos)
		
		offset.position = offset.position.lerp(target_pos, 0.2)
		offset.scale = target_scale
		#print("t: ", t)
		offset.modulate = Color.WHITE.lerp(Color("20110e", 0.5), t)
