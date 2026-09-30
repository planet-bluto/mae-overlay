extends Control
class_name ChatBox

@export var CHAT_BUBBLE_PREFAB: PackedScene
@export var CHAT_BUBBLE_LIMIT := 3
@export var REVERSED := false

func _ready() -> void:
	Chat.on_chat.connect(_chat)

func _chat(message):
	if (CHAT_BUBBLE_PREFAB == null): return
	
	var chat_bubble: ChatBubble = CHAT_BUBBLE_PREFAB.instantiate()
	
	chat_bubble.craft(message) 
	
	add_child(chat_bubble)
	if (not REVERSED):
		if (get_child_count() > CHAT_BUBBLE_LIMIT): get_child(0).queue_free()
	else:
		move_child(chat_bubble, 0)
		if (get_child_count() > CHAT_BUBBLE_LIMIT): get_child(get_child_count() - 1).queue_free()
