class_name Article extends ScrollContainer

func reset() -> void:
	scroll_vertical = 0

func _process(delta: float) -> void:
	if not visible:
		return
	
	var scroll_value = 15
	
	if Input.is_action_pressed("menu"):
		scroll_value = 30
	
	if Input.is_action_pressed("down"):
		scroll_vertical += scroll_value
	elif Input.is_action_pressed("up"):
		scroll_vertical -= scroll_value
