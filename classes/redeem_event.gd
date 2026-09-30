extends Node
class_name RedeemEvent

var id: String
var broadcasterId: String
var broadcasterName: String
var broadcasterDisplayName: String
var userId: String
var userName: String
var userDisplayName: String
var input: String
var status: String
var rewardId: String
var rewardTitle: String
var rewardCost: int
var rewardPrompt: String
var redemptionDate: int

func _init(obj: Dictionary):
	for key in obj:
		self[key] = obj[key]
