extends Node

var able_to_leave: bool = false
var fading_out: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(1.0).timeout
	$CutsceneStuff2.play("tv_fade_in")
	await display_dialogue(preload("uid://dxqwubh1sokp1"))
	$CutsceneStuff.stop()
	$CutsceneStuff.play("gaster_frustration_0")
	await get_tree().create_timer(2.0).timeout
	await display_dialogue(preload("uid://bpx5ksgb3ygoj"))
	$CutsceneStuff.stop()
	$CutsceneStuff.play("gaster_frustration_1")
	await get_tree().create_timer(2.0).timeout
	await display_dialogue(preload("uid://dx4dd6naa72u1"))
	$CutsceneStuff.stop()
	$CutsceneStuff.play("static_1")
	await $CutsceneStuff.animation_finished
	await display_dialogue(preload("uid://b3ngf8lioqa0o"))
	$CutsceneStuff.play("static_2")
	await $CutsceneStuff.animation_finished
	await display_dialogue(preload("uid://dqajqt0c2865l"))
	$CutsceneStuff.play("static_3")
	await $CutsceneStuff.animation_finished
	await display_dialogue(preload("uid://c1rqibv8s8tig"))
	await get_tree().create_timer(1.0).timeout
	$CutsceneStuff.play("static_4")
	await $CutsceneStuff.animation_finished
	await display_dialogue(preload("uid://bqpwoqyot8876"))
	$CutsceneStuff.play("static_5")
	await $CutsceneStuff.animation_finished
	await display_dialogue(preload("uid://c30rdejovkyh2"))
	$CutsceneStuff.play("static_6")
	await $CutsceneStuff.animation_finished
	await display_dialogue(preload("uid://d1ww4ce7535ov"))
	Music.fade_out(4.0)
	$CutsceneStuff.play("static_7")
	await $CutsceneStuff.animation_finished
	%CameraMovement.stop()
	$CameraContainer.position = Vector2.ZERO
	$CameraContainer/Camera2D.offset = Vector2.ZERO
	await get_tree().create_timer(2.0).timeout
	$CutsceneStuff.play("warden_reveal")
	await $CutsceneStuff.animation_finished
	able_to_leave = true
	
	

func display_dialogue(dialogue: Variant) -> void:
	%DialogueBox.visible = true
	Dialogue.display_text(dialogue)
	await Dialogue.text_finished
	Dialogue.clear_text.emit()
	%DialogueBox.visible = false


func _process(delta: float) -> void:
	if not able_to_leave:
		return
	
	
	
	
	if fading_out:
		return

	
	if Input.is_action_just_pressed("confirm") and not fading_out:
		fading_out = true
		var tween = create_tween()
		Sound.play(preload("res://shared/sound_effects/snd_select.wav"))
		tween.tween_property($Fader,"color",Color.BLACK,1.0)
		await tween.finished
		SceneLoader.goto_title()
