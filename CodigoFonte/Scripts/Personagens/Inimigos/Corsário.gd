extends CharacterBody2D

@export var projectile: PackedScene
@onready var attack_list: Array = $AnimationPlayer.get_animation_library("attacks").get_animation_list()
var jump_count:int = 4
var HEALTH:int = 80
var Enemy = self
var hits = 0
var timer = 10
var current_state = "idle"
var level = 0
signal on_floor

func _ready():
	if Transition.Boss_Stats[self.name] == false:
		get_parent().get_node("cutscene").queue_free()
		get_parent().get_parent().get_node("TrocaDeCena/CollisionShape2D").disabled = false
		queue_free()

func jump():
	current_state = "jump"
	if randi_range(1,2) == 1:
		$AnimationPlayer.play("idle")
		await $AnimationPlayer.animation_finished
	if global_position.x < get_parent().get_node("CamTrigger/Marker2D").global_position.x:
		velocity.y = -350
		velocity.x = 320
		$Sprite2D.flip_h =false
		$AnimationPlayer.play("swinging")
	else:
		velocity.y = -360
		velocity.x = -334
		$Sprite2D.flip_h = true
		$AnimationPlayer.play("swinging")
	await $AnimationPlayer.animation_finished
	await on_floor
	if ($Sprite2D.flip_h == true): $Sprite2D.flip_h = false 
	else: $Sprite2D.flip_h = true
	attack()
	jump_count -= 1

func attack():
	current_state = "attack"
	$AnimationPlayer.play("attacks/"+attack_list[randi_range(level,attack_list.size() - 1)])
	await $AnimationPlayer.animation_finished
	if jump_count <= 0 && global_position.x < get_parent().get_node("CamTrigger/Marker2D").global_position.x:
		if HEALTH <= 0:
			$AnimationPlayer.speed_scale = 1
			current_state = "death"
			$AnimationPlayer.play("death")
			await $AnimationPlayer.animation_finished
			queue_free()
			Transition.Boss_Stats[self.name] = false
			get_tree().get_first_node_in_group("player").trapped = false
			get_parent().get_parent().get_node("TrocaDeCena/CollisionShape2D").disabled = false
		else:
			fall()
	else:
		jump()

func fall():
	timer = 5
	current_state = "fall"
	$AnimationPlayer.play("falling")

func get_up():
	$AnimationPlayer.speed_scale += 0.3
	level += 1
	if level > 2:
		level = 2
	current_state = "get_up"
	jump_count = 4
	hits = 0
	$AnimationPlayer.play("get_up")
	await $AnimationPlayer.animation_finished
	attack() 

func aply_damage(damage):
	if current_state == "fall":
		$AnimationPlayer.play("damage")
		await $AnimationPlayer.animation_finished
		HEALTH -= damage
		hits += 1
		if hits >= 4:
			get_up()

func throw_bottle():
	var current_scene = get_tree().get_root().get_child(2)
	var Bullet = projectile.instantiate()
	current_scene.add_child(Bullet)
	Bullet.global_position = global_position
	var distance = abs(get_tree().get_first_node_in_group("player").global_position.x - global_position.x)/2
	Bullet.velocity = (get_tree().get_first_node_in_group("player").global_position + Vector2(0,randi_range(-distance - 20,-distance)) - global_position).normalized() * randi_range(250 + (level * 25),250 + (level * 15))

func _process(delta):
	if current_state == "fall":
		timer -= delta
		if timer <= 0:
			get_up()

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += 400 * delta
	elif velocity.x != 0:
		velocity.x = move_toward(velocity.x, 0, 100)
	else:
		on_floor.emit()
	move_and_slide()
