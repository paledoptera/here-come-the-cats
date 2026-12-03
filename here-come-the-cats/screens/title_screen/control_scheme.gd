extends SoulSelectableButton

var scheme: int = 0
signal control_scheme_changed(new_scheme: int)


func _on_selected(index: int) -> void:
	scheme = wrapi(scheme+1,0,3)
	control_scheme_changed.emit(scheme)
