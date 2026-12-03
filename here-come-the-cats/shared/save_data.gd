class_name SaveData extends RefCounted

const SAVE_PATH = "user://config.cfg"

var volume_master: float = 1.0
var volume_sfx: float = 1.0
var volume_music: float = 1.0

var hide_song_lyrics: bool = false
var simplify_vfx: bool = false


var completed: bool = false
var secret_ending_achieved: bool = false
var no_hitted: bool = false

var keybinds: Dictionary

func save_data() -> void:
	var config = ConfigFile.new()
	config.set_value("game_data","completed",completed)
	config.set_value("game_data","no_hitted",no_hitted)
	config.set_value("game_data","secret_ending_achieved",secret_ending_achieved)
	config.set_value("game_options","volume_master",volume_master)
	config.set_value("game_options","volume_sfx",volume_sfx)
	config.set_value("game_options","volume_music",volume_music)
	config.set_value("game_options","hide_song_lyrics",hide_song_lyrics)
	config.set_value("game_options","simplify_vfx",simplify_vfx)
	config.set_value("game_controls","keybinds",keybinds)
	config.save(SAVE_PATH)
	print("SAVE")

func load_data() -> void:
	var config = ConfigFile.new()
	if config.load(SAVE_PATH) == OK:
		completed = config.get_value("game_data","completed",false)
		no_hitted = config.get_value("game_data","no_hitted",false)
		secret_ending_achieved = config.get_value("game_data","secret_ending_achieved",false)
		volume_master = config.get_value("game_options","volume_master",1.0)
		volume_sfx = config.get_value("game_options","volume_sfx",1.0)
		volume_music = config.get_value("game_options","volume_music",1.0)
		hide_song_lyrics = config.get_value("game_options","hide_song_lyrics",false)
		simplify_vfx = config.get_value("game_options","simplify_vfx",false)
		keybinds = config.get_value("game_controls","keybinds",keybinds)
	
	if keybinds:
		load_keybinds()
	else:
		InputMap.load_from_project_settings()

func load_keybinds() -> void:
	for action in keybinds.keys():
		if not action:
			return
		InputMap.action_erase_events(action)
		for event in keybinds[action]:
			InputMap.action_add_event(action,event)
