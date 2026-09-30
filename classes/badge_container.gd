extends Node
class_name BadgeContainer

@export var badge_size := 32.0

const badge_prefab = preload("res://prefabs/badge.tscn")

func add_badge(tex: Texture2D):
	var badge_inst: TextureRect = badge_prefab.instantiate()
	badge_inst.texture = tex
	badge_inst.size = Vector2(badge_size, badge_size)
	badge_inst.custom_minimum_size = Vector2(badge_size, badge_size)
	add_child(badge_inst)

func update_badge(idx: int, tex: Texture2D):
	var child = get_child(idx)
	if (child == null or child is not TextureRect): return
	
	child.texture = tex
