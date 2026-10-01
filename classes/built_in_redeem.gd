extends Redeem
class_name BuiltInRedeem
#
func _init() -> void:
	type = "builtin"
	#id = ""
	#name = ""
	#
	#data = {
		#RewardData.TITLE: "#noticing"
	#}
	#
	##meta = {}

func execute(event): RedeemManager.emit(true_id, event)
