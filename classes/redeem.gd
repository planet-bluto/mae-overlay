@abstract
extends Resource
class_name Redeem

var type: String
var id: String
var true_id:
	get:
		return id if id != null and not id.is_empty() else RedeemManager.redeems.data.find_key(self)
@export var name: String
@export var data: RewardData
@export var meta: Dictionary
var twitch_id:
	get:
		return null if not RedeemManager.twitch_ids.data.has(true_id) else RedeemManager.twitch_ids.data[true_id]
	set(val):
		RedeemManager.twitch_ids.data[true_id] = val

func toJSON():
	return {
		"type": type,
		"id": true_id,
		"name": name,
		"data": data.toJSON(),
		"meta": meta,
		"twitch_id": twitch_id,
	}

@abstract func execute(event: RedeemEvent)
