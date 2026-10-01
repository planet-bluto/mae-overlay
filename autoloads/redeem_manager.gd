extends Node

@export var BUILT_INS: Dictionary[String, Redeem] = {}

@onready var redeems = PersistJSON.new("redeems", BUILT_INS)
@onready var twitch_ids = PersistJSON.new("redeem_to_twitch_ids")

func _ready() -> void:
	Socket.on_connected.connect(_send_redeem_payload)
	Socket.on("redeem_created", _redeem_created)
	Socket.on("twitch_redeem", _handle_twitch_redeem)
	
	redeems.on_updated.connect(_send_redeem_payload)
	
	for redeem_id in BUILT_INS:
		var redeem = BUILT_INS[redeem_id]
		redeem.id = redeem_id
	
	var built_in_base = BUILT_INS.duplicate(true)
	built_in_base.assign(redeems.data)
	redeems.data = built_in_base

func _handle_twitch_redeem(event_dict: Dictionary):
	var event = RedeemEvent.new(event_dict)
	
	var all_redeems = redeems.data.values()
	var all_redeem_twitch_ids = all_redeems.map(func(redeem: Redeem): return redeem.twitch_id)
	
	if (all_redeem_twitch_ids.has(event.rewardId)):
		var this_redeem_idx: int = all_redeems.find_custom(func(redeem: Redeem): return redeem.twitch_id == event.rewardId)
		if (this_redeem_idx == -1): return
		var this_redeem: Redeem = all_redeems[this_redeem_idx]
		
		this_redeem.execute(event)

func _send_redeem_payload():
	Socket.send("redeem_payload", [redeems.data.values().map(func(redeem: Redeem): return redeem.toJSON())])

func _redeem_created(redeem_id, twitch_id):
	if (not redeems.data.has(redeem_id)): return
	
	print("Assigning twitch_id", redeem_id, twitch_id)
	(redeems.data[redeem_id] as Redeem).twitch_id = twitch_id

func emit(type: String, ...args):
	if (has_user_signal(type)):
		emit_signal.callv([type] + args)

func on(type, callable):
	if (not has_user_signal(type)): add_user_signal(type)
	
	connect(type, callable)
