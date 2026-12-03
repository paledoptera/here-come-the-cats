extends Node

var started: bool = false
var control_screen_open: bool = false

func _ready() -> void:
	Global.save_file.load_data()
	options_refresh()

	
	if Global.save_file.completed or Global.save_file.secret_ending_achieved:
		%Extras.modulate = Color.WHITE
		%Extras.disabled = false
	else:
		%Extras.modulate = Color("6c6c6c")
		%Extras.disabled = true

	$ExtrasMenu.visible = false

	await get_tree().create_timer(4.0).timeout
	$MenuInputManager.open_menu($Options)

func _process(delta: float) -> void:
	if %OptionsMenu in $MenuInputManager.menu_stack:
		%OptionsMenu.visible = true 
	else:
		%OptionsMenu.visible = false
	
	
	if %ExtrasOptions in $MenuInputManager.menu_stack:
		%ExtrasOptions.visible = true
	else:
		%ExtrasOptions.visible = false
	
	if %RebindControlsMenu in $MenuInputManager.menu_stack:
		%RebindControlsMenu.visible = true
	else:
		%RebindControlsMenu.visible = false

func _on_option_selected(index: int) -> void:
	
	match index:
		0: # Start
			Music.fade_out(2.0)
			started = true
			$Soul.visible = false
			$MenuInputManager.close_all_menus()
			$AnimationPlayer.play("fade_out")
			await get_tree().create_timer(3.0).timeout
			if Global.options.skip_prologue:
				SceneLoader.change_scene(preload("uid://ddmjcvocbt7r1"))
			else:
				SceneLoader.change_scene(preload("uid://wfktweg8on8i"))
		1: # Options
			
			$OptionsMenu.visible = true
			$MenuInputManager.open_menu(%OptionsMenu)
		2: # Extras
			extras_gameplay_refresh()
			$ExtrasMenu.visible = true
			$MenuInputManager.open_menu(%ExtrasOptions)
		3: # Quit
			get_tree().quit()
	pass # Replace with function body.

func _on_extras_options_hovered(index: int) -> void:
	for i in %ExtrasOptions.get_children():
		i.modulate = Color.WHITE
		if i.get_index() == index:
			i.modulate = Color.YELLOW
	
	%ExtrasTabs.current_tab = 0
		

func _on_extras_option_selected(index: int) -> void:
	match index:
		0: # Gameplay
			$MenuInputManager.open_menu(%Gameplay)
		1: # Concept Art
			$MenuInputManager.open_menu(%ConceptArt)
		2:
			$MenuInputManager.open_menu(%Other)
		3: # Back to title
			$MenuInputManager.close_menu()
	
	%ExtrasTabs.current_tab = index+1


func _on_gameplay_option_hovered(index: int) -> void:
	for i in %Gameplay.get_children():
		i.modulate = Color.WHITE
		if i.get_index() == index:
			i.modulate = Color.YELLOW

func extras_gameplay_refresh() -> void:
	for i in %Gameplay.get_children():
		if i.name == "Godmode":
			i.get_node("Checkbox").frame = int(Global.options.god_mode)
		elif i.name == "NoHitMode":
			i.get_node("Checkbox").frame = int(Global.options.no_hit_mode)
		elif i.name == "SkipPrologue":
			i.get_node("Checkbox").frame = int(Global.options.skip_prologue)
		
func _on_gameplay_options_selected(index: int) -> void:
	match index:
		0: # God mode
			Global.options.god_mode = not Global.options.god_mode
		1: # No hit mode
			Global.options.no_hit_mode = not Global.options.no_hit_mode
		2: # Skip prologue
			Global.options.skip_prologue = not Global.options.skip_prologue
	
	extras_gameplay_refresh()


func _on_options_option_hovered(index: int) -> void:
	for i in %OptionsMenu.get_children():
		i.modulate = Color.WHITE
		if i.get_index() == index:
			i.modulate = Color.YELLOW

func _on_rebind_controls_option_hovered(index: int) -> void:
	for i in %RebindControlsMenu.get_children():
		i.modulate = Color.WHITE
		if i.get_index() == index:
			i.modulate = Color.YELLOW

func _on_rebind_controls_option_selected(index: int) -> void:
	match index:
		
		7:
			$MenuInputManager.close_menu()

func _on_options_option_selected(index: int) -> void:
	if index < 3:
		for i in %OptionsMenu.get_children():
			i.modulate = Color.WHITE

	match index:
		0:
			$MenuInputManager.open_menu(%MasterSlider)
			%MasterSlider.grab_focus()
			
		1:
			$MenuInputManager.open_menu(%SFXSlider)
			%SFXSlider.grab_focus()
		2:
			$MenuInputManager.open_menu(%MusicSlider)
			%MusicSlider.grab_focus()
		3: # hide lyrics
			Global.save_file.hide_song_lyrics = not Global.save_file.hide_song_lyrics
			Global.save_file.save_data()
		4: # simplify vfx
			Global.save_file.simplify_vfx = not Global.save_file.simplify_vfx
			Global.save_file.save_data()
		5: # remap controls
			$MenuInputManager.open_menu(%RebindControlsMenu)
		6: # back to title
			$MenuInputManager.close_menu()
	
	options_refresh()
	
	print("-6 DB TO LINEAR: ", db_to_linear(-6.0))

func options_refresh() -> void:
	Global.save_file.load_data()
	for i in %OptionsMenu.get_children():
		if i.name == "HideLyrics":
			i.get_node("Checkbox").frame = int(Global.save_file.hide_song_lyrics)
		elif i.name == "SimplifyVFX":
			i.get_node("Checkbox").frame = int(Global.save_file.simplify_vfx)


func _on_action_awaiting_rebind() -> void:
	$MenuInputManager.open_menu(%AwaitingRebindControl)
	$MenuInputManager.can_go_back = false

func _on_action_bound() -> void:
	$MenuInputManager.close_menu()
	$MenuInputManager.can_go_back = true

func _unhandled_input(event: InputEvent) -> void:
	if not control_screen_open:
		return
	
	if event.is_action_pressed("reset_controls"):
		Sound.play(preload("res://shared/sound_effects/snd_smallswing.wav"))
		InputMap.load_from_project_settings()
		Global.save_file.keybinds.clear()
		Global.save_file.save_data()
		for i in %RebindControlsMenu.get_children():
			if i is RebindControlButton:
				i.set_text_for_key()
			


func _on_menu_input_manager_menu_opened() -> void:
	check_if_control_screen_open()

func _on_menu_input_manager_menu_closed() -> void:
	check_if_control_screen_open()

func check_if_control_screen_open() -> void:
	if $MenuInputManager.menu_stack[-1] == %RebindControlsMenu:
		control_screen_open = true
	else:
		control_screen_open = false
	

func _on_concept_art_option_hovered(index: int) -> void:
	var tab = %Pages.get_child(index)
	%Pages.current_tab = index
	tab.reset()
	%PageNum.text = str("Page ",index+1,"/5")


func _on_other_options_hovered(index: int) -> void:
	for i in %Other.get_children():
		i.modulate = Color.WHITE
		if i.get_index() == index:
			i.modulate = Color.YELLOW


func _on_other_options_selected(index: int) -> void:
	match index:
		0: #Replay Credits
			SceneLoader.change_scene(preload("uid://byl3bkak2eqx5"))
		1: #Dev commentary
			OS.shell_open("https://www.youtube.com/watch?v=3jJ3ua4sH8U")
		2: # Gaster log
			SceneLoader.change_scene(preload("uid://cm35xergmk7vf"))
