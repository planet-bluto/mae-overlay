extends ViewportTextureSource
class_name NDITextureSource

#@export var stream: VideoStreamNDI

@export var low_bandwidth: bool = false
@onready var _prev_low_bandwidth: bool = low_bandwidth

@onready var VIDEO_PLAYER: VideoStreamPlayer = $SubViewport/VideoStreamPlayer

const SIZE_OVERRIDES = {
	"ASTRALMACHINESTRIKER (NVIDIA GeForce RTX 4060 3)": Vector2(720.0, 1280.0)
}

func _ready() -> void:
	_update()

func _process(delta: float) -> void:
	_update()

func _update():
	if (VIDEO_PLAYER.stream != stream):
		VIDEO_PLAYER.stream = stream
		VIDEO_PLAYER.play()
	
	#if (VIEWPORT.size < Vector2i.ONE * 5): # you cant be dat small....
	VIDEO_PLAYER.size = (SIZE_OVERRIDES[stream.name] if SIZE_OVERRIDES.has(stream.name) else VIDEO_PLAYER.get_video_texture().get_size())
	VIEWPORT.size = VIDEO_PLAYER.size
	VIDEO_PLAYER.expand = SIZE_OVERRIDES.has(stream.name)

func set_low_bandwidth(to: bool):
	low_bandwidth = to
	
	(VIDEO_PLAYER.stream as VideoStreamNDI).bandwidth = (VideoStreamNDI.NDIlib_recv_bandwidth_lowest if low_bandwidth else VideoStreamNDI.NDIlib_recv_bandwidth_highest)
	
	if (_prev_low_bandwidth != low_bandwidth):
		_prev_low_bandwidth = low_bandwidth
		VIDEO_PLAYER.stop()
		#VIDEO_PLAYER.stream = video_stream # might have to duplicate?
		VIDEO_PLAYER.visible = false
		#(VIDEO_PLAYER.stream as VideoStreamNDI).name = monitor_name
		await get_tree().process_frame
		await get_tree().process_frame
		VIDEO_PLAYER.visible = true
		VIDEO_PLAYER.play()
