extends Node

enum Order { RANDOM, SEQUENTIAL }


signal game_restarted

var options:= CatsOptions.new()

var cause_of_death: String = ""
var save_file:= SaveData.new()

var backtraces: Array



var reset_timer: float = 0.0

func set_volume(bus: int, volume: float) -> void:
	match bus:
		0:
			save_file.volume_master = volume
		1:
			save_file.volume_sfx = volume
		2:
			save_file.volume_music = volume
	save_file.save_data()

func get_volume() -> Vector3:
	save_file.load_data()
	var vec: Vector3
	vec.x = save_file.volume_master
	vec.y = save_file.volume_sfx
	vec.z = save_file.volume_music
	return vec

func update_audio_buses() -> void:
	print("TEST")
	var volume_levels = [Global.save_file.volume_master,Global.save_file.volume_sfx,Global.save_file.volume_music]
	
	print("VOLUME MASTER: ", Global.save_file.volume_master)
	print("AUDIO LEVELS: ", volume_levels)
	
	for i in range(3):
		print(i)
		var volume = volume_levels[i]
		if i == 2:
			volume*=0.5
		AudioServer.set_bus_volume_db(
			i,
			linear_to_db(volume)
		)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("fullscreen"):
		var mode := DisplayServer.window_get_mode()
		var is_window: bool = mode != DisplayServer.WINDOW_MODE_FULLSCREEN
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if is_window else DisplayServer.WINDOW_MODE_WINDOWED)
