extends Object
class_name PersistJSON

signal on_updated()

var data: Dictionary = {} # Dude it's like a fucking Ref value Vue Typescript (I am brainrotted)
var prev_hash = data.hash()

var json_key: String
var defaults = {}

# is it this easy?........ nah can't be dat east
# WARNING: this shit might start holding the app when you don't mean it too
# so... keep that in mind...
func _init(key: String, _defaults = {}):
	json_key = key
	defaults = _defaults
	
	var file = FileAccess.open("user://%s.dat" % json_key, FileAccess.READ)
	if (file != null):
		var res = file.get_var(true)
		if (res != null):
			data = res
	
	StorageController.storage_insts.append(self)

func _update():
	prev_hash = data.hash()
	print("Updating '%s'..." % json_key)
	on_updated.emit()
	
	var file = FileAccess.open("user://%s.dat" % json_key, FileAccess.WRITE)
	file.store_var(data, true)

func _process(_delta):
	var this_hash = data.hash()
	if (prev_hash != this_hash):
		_update()

func getItem(key: Variant):
	if (data.has(key)):
		return data[key]
	else:
		if (defaults.has(key)):
			return defaults[key]
	
	return null

func setItem(key: Variant, value: Variant):
	data[key] = value
	_update()

func pushItem(key: Variant, value: Variant):
	var arr: Array = getItem(key)
	arr.append(value)
	data[key] = arr
	_update()
