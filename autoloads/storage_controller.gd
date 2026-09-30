extends Node

var storage_insts: Array[PersistJSON] = []

func _process(delta):
	for storage in storage_insts:
		storage._process(delta) # Smile :)

# hello??
