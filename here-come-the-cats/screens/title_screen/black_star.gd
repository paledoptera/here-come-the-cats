extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().physics_frame
	if Global.save_file.secret_ending_achieved:
		visible = true
	else:
		visible = false
