extends Control

const add_sound_redeem_popup_prefab = preload("res://prefabs/popups/add_sound_redeem.tscn")
#const add_graffiti_redeem_popup_prefab = preload("res://prefabs/popups/add_graffiti_redeem.tscn")
const ui_custom_redeem_prefab = preload("res://prefabs/ui_custom_redeem.tscn")

func f(name: String): return find_children(name)[0]
func n(group: String): return get_tree().get_first_node_in_group(group)

@onready var SettingsButton: Button = f("SettingsButton")
@onready var CloseSettingsButton: Button = f("CloseSettingsButton")

@onready var AddSoundRedeem: Button = f("AddSoundRedeem")
@onready var AddGraffitiRedeem: Button = f("AddGraffitiRedeem")
@onready var CustomRedeemContainer: VBoxContainer = f("CustomRedeemContainer")

var settings_opened = false

func _ready() -> void:
	SettingsButton.pressed.connect(func(): settings_opened = true)
	CloseSettingsButton.pressed.connect(func(): settings_opened = false)
	
	AddSoundRedeem.pressed.connect(_add_sound_prompt)
	AddGraffitiRedeem.pressed.connect(_add_graffiti_prompt)
	
	RedeemManager.redeems.on_updated.connect(_render_custom_redeems)
	_render_custom_redeems()

func _add_sound_prompt():
	var results = await PopupManager.popup(add_sound_redeem_popup_prefab)
	print("_add_sound_prompt: ", results)
	if (results == null): return
	
	var err = GlobalSoundManager.copy(results.path)
	if (err != OK): return
	RedeemManager.redeems.data[(results.name as String).to_snake_case()] = SoundRedeem.make(results.name, results.cost, results.path)

func _add_graffiti_prompt(): pass

func _render_custom_redeems():
	for child in CustomRedeemContainer.get_children():
		child.queue_free()
	
	for redeem_id in RedeemManager.redeems.data:
		var redeem: Redeem = RedeemManager.redeems.data[redeem_id]
		if (redeem.type != "custom"): continue
		
		var ui_custom_redeem: UICustomRedeem = ui_custom_redeem_prefab.instantiate()
		ui_custom_redeem.redeem = redeem
		
		CustomRedeemContainer.add_child(ui_custom_redeem)

func _process(delta: float) -> void:
	$TextureRect.texture = Visuals.get_texture()
	$Settings.visible = settings_opened
	SettingsButton.visible = (not settings_opened)
	
	$FPSCounter.text = "FPS: %s" % Performance.get_monitor(Performance.TIME_FPS)
	$ObjectCounter.text = "ObjectCount: %s" % Performance.get_monitor(Performance.OBJECT_COUNT)
