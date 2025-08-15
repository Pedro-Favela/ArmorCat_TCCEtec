extends CanvasLayer

var d_file: String
var dialogue = {}
var dialogue_id = 0
var next_d
var text_length = 0
var ferreirostats = "pre ferreiro"

func _ready():
	if Transition.Boss_Stats["Corsário"] == false:
		ferreirostats = "pos ferreiro"
	if get_parent().is_in_group("npc"):
		d_file = "res://Assets/Dialogues/" + get_parent().NPC_id + ".JSON"
		$Node2D/NPC/AnimationPlayer.play(get_parent().NPC_id)
#	elif get_parent().is_in_group("boss"):
#		d_file = "res://Assets/Dialogues/" + get_parent().name + ".JSON"
#		$Node2D/NPC/AnimationPlayer.play(get_parent().name)
	else:
		d_file = "res://Assets/Dialogues/Armazenador.JSON"
		$Node2D/NPC/AnimationPlayer.play("Armazenador")
	$AnimationPlayer.play("enter")
	await $AnimationPlayer.animation_finished
	get_tree().paused = true
	dialogue = load_dialogue()
	if dialogue != null:
		update_dialogue()
	else:
		return
	$Node2D/Name.visible_ratio = 0
	pass

func _process(_delta):
	$Node2D.global_position.x = get_viewport().get_visible_rect().size.x/2
	if $Node2D/Text.visible_ratio != 1:
		var d = $Node2D/Text.visible_characters
		text_length += 0.5
		$Node2D/Text.visible_characters = text_length
		if d == $Node2D/Text.visible_characters:
			$AudioStreamPlayer.pitch_scale = randf_range(0.9,1.1)
			$AudioStreamPlayer.play()
	if $Node2D/Name.visible_ratio != 1:
		$Node2D/Name.visible_characters = text_length

func _input(event):
	if (Input.is_action_just_pressed("Action") or (event is InputEventKey and event.pressed and event.keycode == KEY_SPACE))&& dialogue.size() > 0:
		if $Node2D/Text.visible_ratio != 1:
			$Node2D/Text.visible_ratio = 1
			$Node2D/Name.visible_ratio = 1
		else:
			dialogue_id += 1
			update_dialogue()
		text_length = 0

func load_dialogue():
	var file = FileAccess.open(d_file,FileAccess.READ)
	var text
	if file != null:
		text = file.get_as_text()
		var finish = JSON.parse_string(text)
		return finish
	else:
		get_tree().paused = false
		queue_free()
	

func update_dialogue():
	if dialogue_id >= dialogue["dialogue"][ferreirostats].size():
		get_tree().paused = false
		if "FerreiroAmarrado" in get_parent().name:
			for child in get_parent().get_children():
				if !child is AnimationPlayer:
					child.hide()
		$AnimationPlayer.play_backwards("enter")
		PlayerStats.interaction_timer = 0.3
		await $AnimationPlayer.animation_finished
		if "FerreiroAmarrado" in get_parent().name:
			get_parent().queue_free()
		if get_parent() is Interactables:
			get_parent().interacted = false
		queue_free()
		return
	$Node2D/Name.text = "[center]%s[/center]" % dialogue["name"]
	$Node2D/Text.text = dialogue["dialogue"][ferreirostats][dialogue_id]
	$Node2D/Text.visible_ratio = 0

	
