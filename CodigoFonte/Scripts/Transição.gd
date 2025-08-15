extends CanvasLayer

const Stages = [
	preload("res://Cenas/Stages/stage_1.tscn"),
	preload("res://Cenas/Stages/stage_2.tscn"),
	preload("res://Cenas/Stages/stage_3.tscn"),
	preload("res://Cenas/Stages/stage_7.tscn"),
	preload("res://Cenas/Stages/first cutscene.tscn"),
	preload("res://Cenas/Stages/menu.tscn"),
	preload("res://Cenas/Stages/stage_5.tscn")#creds
	]

var Enemy_Stats: Dictionary = {}
var Boss_Stats: Dictionary = {"Corsário":true}
var current_scene

func _ready():
	current_scene = get_tree().get_root().get_child(2)
	$Sprite2D.hide()

func MudaDeCena(Stage_id,Pos: Vector2, Dead: bool = false):
	current_scene = get_tree().get_root().get_child(2)
	var stage = current_scene.get_path()
	if Stage_id is int:
		stage = Stages[Stage_id]
	elif Stage_id is String:
		stage = Stage_id
	
	
	if $AnimationPlayer.is_playing():
		await $AnimationPlayer.animation_finished
	$Sprite2D.scale.x = get_viewport().get_visible_rect().size.x/230.0 #Screen size/Sprite width
	$Sprite2D.show()
	$AnimationPlayer.play("TransIn")
	await $AnimationPlayer.animation_finished
	
	
	
	match Dead:
		false:
			PlayerStats.CHECKPOINT = Pos
			SaveData()
			current_scene.queue_free() 
			get_tree().change_scene_to_packed(stage)
			
		true:
			PlayerStats.LIVES -= 1
			if PlayerStats.LIVES <= 0:
				pass
			else:
				get_tree().reload_current_scene()
				PlayerStats.HEALTH = 100
			
	
#	await get_tree().get_root().child_entered_tree
	current_scene = get_tree().get_root().get_child(2)
	if current_scene.get_node("Player"):
		current_scene.get_node("Player").position = PlayerStats.CHECKPOINT
	$AnimationPlayer.play("TransOut")
	await $AnimationPlayer.animation_finished
	$Sprite2D.hide()

func _input(event):
	if event is InputEventKey and event.pressed:
		if (event.keycode == KEY_P) and get_tree().get_root().get_child(2) is Stages:
			if Boss_Stats["Corsário"] == true:
				Boss_Stats["Corsário"] = false
			print(Boss_Stats["Corsário"])
#			if get_tree().paused == false:
#				get_tree().paused = true
#			else:
#				get_tree().paused = false

func SaveData():
	var current_scene = get_tree().get_root().get_child(2)
	if current_scene.is_in_group("Stages"):
		if !(current_scene.name in Enemy_Stats):
			Enemy_Stats[current_scene.name] = {}
			for child in current_scene.get_children():
				if child.is_in_group("enemy"):
					Enemy_Stats[current_scene.name][child.name] = {}
					Enemy_Stats[current_scene.name][child.name]["position"] = round(child.global_position)
					Enemy_Stats[current_scene.name][child.name]["health"] = child.Enemy.HEALTH
