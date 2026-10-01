@abstract
extends PopupPanel
class_name EasyPopup

func f(name: String): return null if find_children(name).size() == 0 else find_children(name)[0]
func n(group: String): return get_tree().get_first_node_in_group(group)

signal on_submitted(result: Variant)

@onready var SubmitButton: Button = f("SubmitButton")
@onready var CancelButton: Button = f("CancelButton")

func _ready() -> void:
	if (SubmitButton):
		SubmitButton.pressed.connect(_submit_button_pressed)
	if (CancelButton):
		CancelButton.pressed.connect(func(): on_submitted.emit(null))

func _submit_button_pressed():
	var result = submit()
	on_submitted.emit(result)

@abstract func submit() -> Variant
#func cancel(): on_submitted.emit(null)

func makeChooseFileButton(button: Button, label = null):
	var dialog: FileDialog = button.get_node_or_null("FileDialog")
	if (dialog == null or dialog is not FileDialog):
		push_warning("This method only works with a button with a FileDialog child!")
		return
	
	button.pressed.connect(func(): dialog.popup())
	
	dialog.file_selected.connect(func(path): 
		button.set_meta("value", path)
		button.set_meta("type", "path")
		if (label): (label as Label).text = path
	)
	dialog.files_selected.connect(func(paths): 
		button.set_meta("value", paths)
		button.set_meta("type", "paths")
		if (label): (label as Label).text = paths
	)
	dialog.dir_selected.connect(func(dir):
		button.set_meta("value", dir)
		button.set_meta("type", "dir")
		if (label): (label as Label).text = dir
	)

func makeRedeemsDropDown(button: OptionButton):
	var twitch_redeems: Array = await Socket.sendWithAck("get_twitch_redeems")
	
	button.clear()
	
	for twitch_redeem_idx in twitch_redeems.size():
		var twitch_redeem = twitch_redeems[twitch_redeem_idx]
		button.add_item("%s (%s)" % [twitch_redeem.title, twitch_redeem.id])
		button.set_item_metadata(twitch_redeem_idx, twitch_redeem)
