extends EasyPopup

@onready var NameInput: LineEdit = f("NameInput")
@onready var ChooseFileButton: Button = f("ChooseFileButton")
@onready var ChooseFileButtonSelectedLabel: Label = f("SelectedFiles")
@onready var CostInput: SpinBox = f("CostInput")

func _ready() -> void:
	super()
	makeChooseFileButton(ChooseFileButton, ChooseFileButtonSelectedLabel)

func submit():
	return {
		"name": NameInput.text,
		"path": ChooseFileButton.get_meta("value", null),
		"cost": CostInput.value
	}
