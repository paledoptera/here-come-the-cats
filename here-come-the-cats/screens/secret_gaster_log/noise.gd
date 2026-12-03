extends TextureRect



func _on_timer_timeout() -> void:
	texture.noise.seed = randi()
