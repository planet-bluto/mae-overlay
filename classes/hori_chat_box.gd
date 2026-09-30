@tool
extends ChatBox

func _process(delta: float) -> void:
	for child_idx in get_child_count():
		var rev_child_idx = get_child_count() - child_idx - 1
		var child = get_child(child_idx)
		child.position = Vector2.ZERO
		var offset: Control = child.get_node("InnerTransform/Offset")
		
		
		var target_pos = Vector2(rev_child_idx * -175, rev_child_idx * 50)
		
		#print("target_pos: ", target_pos)
		
		offset.position = offset.position.lerp(target_pos, 0.2)
		var t = (float(rev_child_idx) / 4)
		#print("t: ", t)
		offset.modulate = Color.WHITE.lerp(Color("20110e", 0.5), t)
