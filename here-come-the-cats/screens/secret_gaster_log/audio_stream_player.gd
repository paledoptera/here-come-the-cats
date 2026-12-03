extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	volume_linear = 1.5*(float(get_parent().modulate.a)*2)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	volume_linear = 1.5*(float(get_parent().modulate.a)*3)
