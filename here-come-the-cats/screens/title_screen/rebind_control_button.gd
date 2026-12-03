class_name RebindControlButton extends RPGMenuButton

@export var action_name : String = "left"
@export var scheme: int = 0

signal awaiting_rebind
signal bound

var current_texts: Array[String]
var current_events: Array[InputEvent]

const CONTROLLER_ACTIONS = [11,13,12,14,3,2,0,1]

func _ready() -> void:
	super()
	set_process_unhandled_input(false)
	set_action_name()
	set_text_for_key()

func set_action_name() -> void:
	var action_text = "Unassigned"
	
	match action_name:
		"left":
			action_text = "Move Left"
		"right":
			action_text = "Move Right"
		"up":
			action_text = "Move Up"
		"down":
			action_text = "Move Down"
		"confirm":
			action_text = "Confirm"
		"cancel":
			action_text = "Cancel"
		"menu":
			action_text = "Swap Color"
	
	$Label.text = action_text


func set_text_for_key() -> void:
	var action_events = InputMap.action_get_events(action_name)
	
	current_texts.clear()
	
	var key_labels = [$Key1,$Key2,$Key3]
	
	for i in key_labels:
		i.visible = false
	
	for i in range(3):
		if i >= action_events.size():
			$ControllerButton.position.x = 480.0
			break
		else:
			$ControllerButton.position.x = 266.0
			
		var action_event = action_events[i]
		if not action_event:
			continue
		
		if action_event is InputEventJoypadButton:
			var string = str("Button ", action_event.button_index)
			if action_event.button_index not in CONTROLLER_ACTIONS:
				key_labels[i].visible = true
				key_labels[i].text = string
				$ControllerButton.visible = false
				current_texts.append(string)
			else:
				$ControllerButton.frame = CONTROLLER_ACTIONS.find(action_event.button_index)
				$ControllerButton.visible = true
				key_labels[i].visible = false
				current_texts.append(string)
		
		elif action_event is InputEventKey:
			var action_keycode = OS.get_keycode_string(action_event.physical_keycode)
			key_labels[i].text = "%s" % action_keycode
			current_texts.append(key_labels[i].text)
			$ControllerButton.visible = false
			key_labels[i].visible = true
	
	current_events.append(action_events[scheme])





func _on_selected(index: int) -> void:
	$AnimationPlayer.play("waiting")
	awaiting_rebind.emit()
	if $ControllerButton.position.x == 480.0:
		$ControllerButton.visible = false
		$Key1.visible = true
	await get_tree().create_timer(0.1).timeout
	set_process_unhandled_input(true)

		
	
	
func _unhandled_input(event):

	if event.is_action("reset_controls") or event.is_action("quit_game"):
		return
	
	if event is InputEventKey and event.pressed:
		rebind_action_key(event)
	if event is InputEventJoypadButton and event.pressed:
		rebind_action_joypad_button(event)

func rebind_action_key(event: InputEventKey) -> void:
	var is_duplicate = false
	var action_event=event
	var action_keycode=OS.get_keycode_string(action_event.physical_keycode)
	for i in get_tree().get_nodes_in_group("hotkey_button"):
		if i.action_name!=self.action_name:
			if action_keycode in i.current_texts:
				is_duplicate=true
				break
	if not is_duplicate:
		
		rebind_action(event)
	else:
		if event.pressed:
			Sound.play(preload("uid://bi7px1mguwaaa"))


func rebind_action_joypad_button(event: InputEventJoypadButton) -> void:
	var is_duplicate = false
	var action_event = event
	var button_index = event.button_index
	var action_keycode = str("Button ", button_index)
	for i in get_tree().get_nodes_in_group("hotkey_button"):
		if i.action_name!=self.action_name:
			if action_keycode in i.current_texts:
				is_duplicate=true
				break
	if not is_duplicate:
		rebind_action(event)
	else:
		if event.pressed:
			Sound.play(preload("uid://bi7px1mguwaaa"))



func rebind_action(event) -> void:
	Sound.play(preload("uid://bkwccpjhvge2b"))
	InputMap.action_erase_events(action_name)
	InputMap.action_add_event(action_name,event)
	
	match action_name:
		"left","right","up","down":
			var ui_action = "ui_" + action_name
			InputMap.action_erase_events(ui_action)
			InputMap.action_add_event(ui_action,event)
	
	set_process_unhandled_input(false)
	await get_tree().create_timer(0.1).timeout
	$AnimationPlayer.stop()
	set_text_for_key()
	bound.emit()
	Global.save_file.keybinds[action_name] = InputMap.action_get_events(action_name)
	Global.save_file.save_data()
	print("INPUT ACTION SET ", action_name, " = ", InputMap.action_get_events(action_name))
