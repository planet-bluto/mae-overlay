@abstract
extends Resource
class_name Redeem

var type: String
var id: String
@export var name: String
@export var data: RewardData
@export var meta: Dictionary
var twitch_id:
	get:
		return null if not RedeemManager.twitch_ids.data.has(id) else RedeemManager.twitch_ids.data[id]
	set(val):
		RedeemManager.twitch_ids.data[id] = val

func toJSON():
	return {
		"type": type,
		"id": id,
		"name": name,
		"data": data.toJSON(),
		"meta": meta,
		"twitch_id": twitch_id,
	}

@abstract func execute(event: RedeemEvent)
