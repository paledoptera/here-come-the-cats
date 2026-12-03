extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Music.stop()
	await get_tree().create_timer(2.0).timeout
	SceneLoader.change_scene(SceneLoader.GASTER_LOG)
