extends Resource
class_name RewardData

## The title of the reward
const TITLE = "title"
## The title of the reward
@export var title := ""
## The channel points cost of the reward.
const COST = "cost"
## The channel points cost of the reward.
@export var cost := 1
## The prompt shown to users when redeeming the reward.
const PROMPT = "prompt"
## The prompt shown to users when redeeming the reward.
@export var prompt := ""
## Whether the reward is enabled (shown to users).
const IS_ENABLED = "isEnabled"
## Whether the reward is enabled (shown to users).
@export var isEnabled := true
## The hex code of the background color of the reward.
const BACKGROUND_COLOR = "backgroundColor"
## The hex code of the background color of the reward.
@export var backgroundColor := Color("#551e00")
## Whether the reward requires user input to be redeemed.
const USER_INPUT_REQUIRED = "userInputRequired"
## Whether the reward requires user input to be redeemed.
@export var userInputRequired := false
## The maximum number of redemptions of the reward per stream. 0 or `null` means no limit.
const MAX_REDEMPTIONS_PER_STREAM = "maxRedemptionsPerStream"
## The maximum number of redemptions of the reward per stream. 0 or `null` means no limit.
@export var maxRedemptionsPerStream := 0
## The maximum number of redemptions of the reward per stream for each user. 0 or `null` means no limit.
const MAX_REDEMPTIONS_PER_USER_PER_STREAM = "maxRedemptionsPerUserPerStream"
## The maximum number of redemptions of the reward per stream for each user. 0 or `null` means no limit.
@export var maxRedemptionsPerUserPerStream := 0
## The cooldown between two redemptions of the reward, in seconds. 0 or `null` means no cooldown.
const GLOBAL_COOLDOWN = "globalCooldown"
## The cooldown between two redemptions of the reward, in seconds. 0 or `null` means no cooldown.
@export var globalCooldown := 0
## Whether the redemption should automatically set its status to fulfilled.
const AUTO_FULFILL = "autoFulfill"
## Whether the redemption should automatically set its status to fulfilled.
@export var autoFulfill := true

static func make(data: Dictionary):
	var data_keys = RewardData.new()
	
	for key in data:
		data_keys[key] = data[key]
	
	return data_keys

func toJSON():
	return {
		"title": title,
		"cost": cost,
		"prompt": prompt,
		"isEnabled": isEnabled,
		"backgroundColor": "#" + backgroundColor.to_html(false),
		"userInputRequired": userInputRequired,
		"maxRedemptionsPerStream": maxRedemptionsPerStream,
		"maxRedemptionsPerUserPerStream": maxRedemptionsPerUserPerStream,
		"globalCooldown": globalCooldown,
		"autoFulfill": autoFulfill,
	}
