extends Node

const SOUND_FX_DIRNAME = "sound_fxs"
const SOUND_FX_DIR = "user://%s/" % SOUND_FX_DIRNAME

@onready var dir = DirAccess.open(SOUND_FX_DIR)

func _ready() -> void:
	if (dir == null):
		DirAccess.make_dir_absolute(SOUND_FX_DIR)
		dir = DirAccess.open(SOUND_FX_DIR)
	
	var files = dir.get_files()
	print("files: ", files)
	for filename: String in files: _setup_file(filename)

func _setup_file(filename: String):
	var filepath = (SOUND_FX_DIR.path_join(filename))
	
	var stream: AudioStream
	var ext = filepath.get_extension().to_lower()
	match ext:
		"mp3":
			stream = AudioStreamMP3.load_from_file(filepath)
		"wav":
			stream = AudioStreamWAV.load_from_file(filepath)
		"ogg":
			stream = AudioStreamOggVorbis.load_from_file(filepath)
	if (stream == null): return
	
	var player = AudioStreamPlayer.new()
	player.name = filename.get_basename()
	player.stream = stream
	
	add_child(player)

func play_sound(sound_id: String):
	var sound_player: AudioStreamPlayer = get_node_or_null(sound_id)
	if (sound_player == null):
		push_warning("Sound ID %s not found!" % sound_id)
		return
	
	sound_player.play()

func copy(path: String):
	var err = DirAccess.copy_absolute(path, SOUND_FX_DIR.path_join(path.get_file()))
	if (err != OK): return
	
	_setup_file(path.get_file())
	return err

func delete(filename: String):
	var filepath = (SOUND_FX_DIR.path_join(filename))
	
	var player = get_node_or_null(filename.get_basename())
	if (player): player.queue_free()
	
	return DirAccess.remove_absolute(filepath)
