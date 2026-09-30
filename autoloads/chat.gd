extends Node

signal on_chat(message: Dictionary)
signal on_chat_removed(ids: Array)

func _ready() -> void:
	Socket.on("chat", _chat)
	Socket.on("chat_remove", _chat_removed)

func _chat(message):
	on_chat.emit(message)

func _chat_removed(payload):
	var ids: Array = payload.ids
	
	on_chat_removed.emit(ids)
