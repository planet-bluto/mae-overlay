extends PanelContainer
class_name UICustomRedeem

func f(name: String): return null if find_children(name).size() == 0 else find_children(name)[0]

@export var redeem: Redeem

@onready var RedeemNameLabel: Label = f("RedeemNameLabel")
@onready var RedeemIDLabel: Label = f("RedeemIDLabel")
@onready var RedeemMetaLabel: Label = f("RedeemMetaLabel")
@onready var DeleteButton: Button = f("DeleteButton")

func _ready() -> void:
	DeleteButton.pressed.connect(_delete_redeem)

func _process(delta: float) -> void:
	RedeemNameLabel.text = redeem.name
	RedeemIDLabel.text = "%s - %s" % [redeem.true_id, redeem.twitch_id]
	RedeemMetaLabel.text = ", ".join(redeem.meta.values())

func _delete_redeem():
	var redeem_to_delete = RedeemManager.redeems.data[redeem.true_id]
	
	if (redeem_to_delete is SoundRedeem and redeem_to_delete.meta.has("sound_filename")):
		GlobalSoundManager.delete(redeem_to_delete.meta.sound_filename)
	
	RedeemManager.redeems.data.erase(redeem.true_id)
