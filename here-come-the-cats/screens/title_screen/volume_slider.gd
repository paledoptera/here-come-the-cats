extends HSlider


@export var ind: int = 0
@export var sfx: AudioStream

func _ready() -> void:
	var volume_vec = Global.get_volume()
	var volume: float = 1.0
	match ind:
		0:
			volume = volume_vec.x
		1:
			volume = volume_vec.y
		2:
			volume = volume_vec.z
	
	Global.set_volume(ind,volume)
	Global.update_audio_buses()
	value = volume
	value_changed.connect(_on_value_changed)

func _on_value_changed(value: float) -> void:
	if sfx:
		Sound.play(sfx)
	
	Global.set_volume(ind,value)
	Global.update_audio_buses()
