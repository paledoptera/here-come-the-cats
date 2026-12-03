extends Node
func _ready() -> void:
	
	Flags.story.secret_ending_triggered = true
	Global.save_file.secret_ending_achieved = true
	Global.save_file.save_data()
	
	
	pass
	#await get_tree().create_timer(1.0).timeout
	$AnimationPlayer.play("dess_crawl")
	await $AnimationPlayer.animation_finished
	await display_dialogue(preload("uid://dcvxge41ud7qo"))
	$AnimationPlayer.play("dess_crawl")
	await $AnimationPlayer.animation_finished
	await display_dialogue(preload("uid://b5h2ll0o751wv"))
	$AnimationPlayer.play("dess_tug_back")
	await $AnimationPlayer.animation_finished
	$AnimationPlayer2.play("gaster_speech")
	await $AnimationPlayer2.animation_finished
	SceneLoader.change_scene(preload("uid://byl3bkak2eqx5"))

	
	#$AnimationPlayer.queue("walk_to_guitar")
	#$AnimationPlayer.queue("guitar_tune")
	#await get_tree().create_timer(0.5).timeout
	#Music.enable_rhythm = false
	#Music.play(preload("uid://djc7ap5o0cu3c"),1.0,0.0)
	#await get_tree().create_timer(1.5).timeout
	#await display_dialogue(preload("uid://dgg7i6ywnhlh2"))
	#$AnimationPlayer.play("flop")
	#await $AnimationPlayer.animation_finished
	#$AnimationPlayer.play("pan_over")
	#await get_tree().create_timer(1.5).timeout
	#await display_dialogue(preload("uid://cgl387m7bi5uw"))

func dess_step() -> void:
	$Dess.position.x -= 20.0
	$Dess.get_node("AnimationPlayer").play("step")

func display_dialogue(dialogue: Variant) -> void:
	%DialogueBox.visible = true
	Dialogue.display_text(dialogue)
	await Dialogue.text_finished
	Dialogue.clear_text.emit()
	%DialogueBox.visible = false
