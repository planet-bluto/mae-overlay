extends Redeem
class_name SoundRedeem
#
func _init():
	type = "custom"

static func make(name: String, cost: int, path: String) -> SoundRedeem:
	var sound_redeem = SoundRedeem.new()
	sound_redeem.name = name
	sound_redeem.data = RewardData.make({
		RewardData.TITLE: name,
		RewardData.COST: cost,
		RewardData.GLOBAL_COOLDOWN: 10
	})
	sound_redeem.meta["sound_filename"] = path.get_file()
	sound_redeem.meta["sound_id"] = path.get_file().get_basename()
	
	return sound_redeem

func execute(_event):
	print("Attempting to play sound: ", meta.sound_id)
	GlobalSoundManager.play_sound(meta.sound_id)
