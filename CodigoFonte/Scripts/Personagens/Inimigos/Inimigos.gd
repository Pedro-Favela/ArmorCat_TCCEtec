extends CharacterBody2D

@onready var player: CharacterBody2D = get_tree().get_first_node_in_group("player")
@onready var anim = get_node("AnimationPlayer")
@onready var marker = get_node("Marker2D")
@onready var sprite = get_node("Sprite2D")
@onready var pulocheck = get_node("PuloCheck")
@onready var wallcheck = get_node("WallCheck")
@onready var DamageArea = get_node("Damage/CollisionShape2D")
@export_enum("Bucaneiro1","Bucaneiro2","Cultista") var Enemy_id: String = "Bucaneiro1"
var Enemy_Types: Dictionary 
var Enemy: Enemy_stats

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var direction: int = 1
var distance: float

var current_state: int = IDLE
enum{
	ATTACK,
	IDLE,
	CHASE,
	ESCAPE,
	JUMP,
	DAMAGE,
	DEATH,
	NOTHING
}

var BulletSCN = preload("res://Cenas/Inimigos/bullet.tscn")


func _ready():
	for child  in  get_children():
		if child is Enemy_stats:
			Enemy_Types[child.name.to_lower()] = child
	
	Enemy = Enemy_Types[Enemy_id.to_lower()]
	

func _process(_delta: float):
	
	
	sprite.flip_h = (direction == -1)
	pulocheck.target_position.x = -24 if direction == -1 else 24
	wallcheck.target_position.x = -24 if direction == -1 else 24

	
	
	

func _physics_process(delta: float):
	move_and_slide()
	if player == null:
		player = get_tree().get_first_node_in_group("player")
	elif player:
		distance = abs(player.global_position.x - global_position.x)
	
	if !is_on_floor():
		velocity.y += gravity * delta
		if velocity.y > 600:
				velocity.y = 600
	
	if current_state != DAMAGE:
		velocity.x = move_toward(velocity.x, direction * Enemy.SPEED, 15)
	
#	STATE MACHINE
	match current_state:
		IDLE:
			if distance < Enemy.MAX_DISTANCE:
				current_state = CHASE
			
			if Enemy.patrol > 0:
				anim.play(Enemy_id.to_lower() + "/Run")
				if is_on_wall():
					direction *= -1
					velocity.x = Enemy.SPEED * direction
				Enemy.patrol -= delta
			elif Enemy.rest > 0:
				
				anim.play(Enemy_id.to_lower() + "/Idle")
				Enemy.SPEED = 0
				Enemy.rest -= delta
			else:
				Enemy.SPEED = 20
				direction *= -1
				Enemy.patrol = randi_range(3,6)
				Enemy.rest = randi_range(2,4)
				
		CHASE:
			if wallcheck.is_colliding():
				current_state = ATTACK 
			if pulocheck.is_colliding() && is_on_floor() && Enemy.SPEED > 75:
				velocity += Vector2(0,-300)
				current_state = JUMP
			
			Enemy.SPEED = 85
			
			if player.global_position.x < global_position.x:
				direction = -1
			elif player.global_position.x > global_position.x:
				direction = 1

			if distance >= Enemy.MAX_DISTANCE:
				current_state = IDLE
			elif distance <= Enemy.MIN_DISTANCE && Enemy.RANGED:
				current_state = ESCAPE
			elif distance < Enemy.ATTACK_DISTANCE.x && distance > Enemy.ATTACK_DISTANCE.y:
				current_state = ATTACK
			anim.play(Enemy_id.to_lower() + "/Run")
		ESCAPE:
			if pulocheck.is_colliding() || wallcheck.is_colliding():
				current_state = ATTACK 
			anim.play(Enemy_id.to_lower() + "/WalkingBackwards")
			
			Enemy.SPEED = 50

			if player.global_position.x < global_position.x:
				direction = 1
			elif player.global_position.x > global_position.x:
				direction = -1

			if is_on_wall():
				current_state = ATTACK

			if distance >= 150:
				current_state = CHASE
		JUMP:
			if velocity.y < 0:
				anim.play(Enemy_id.to_lower() + "/Jump")
			if velocity.y > 0:
				anim.play(Enemy_id.to_lower() + "/Fall")
			elif is_on_floor() && velocity.y == 0:
				current_state = IDLE
		ATTACK:
			if Enemy.RANGED:	
				if player.global_position.x < global_position.x:
					direction = -1
				elif player.global_position.x > global_position.x:
					direction = 1
			Enemy.SPEED = 0
			
			if is_on_floor():
				marker.position.x = -10 if direction == -1 else 10
				DamageArea.position.x = -6.5 if direction == -1 else 6.5
				anim.play(Enemy_id.to_lower() + "/Attack")
				await anim.animation_finished
				current_state = CHASE
		DAMAGE:
			if Enemy.HEALTH >= 1:
				anim.play(Enemy_id.to_lower() + "/Damage")
				await anim.animation_finished
				current_state = CHASE
			else:
				current_state = DEATH
		DEATH:
			
			pulocheck.enabled = false
			wallcheck.enabled = false
			self.set_collision_layer_value(2, false)
			
			anim.play(Enemy_id.to_lower() + "/Death")
			await anim.animation_finished
			Enemy.SPEED = 0
			current_state = NOTHING
		
func aply_damage(damage: int):
	Enemy.HEALTH -= damage
	var k_dir #knockback direction
	if player.global_position.x - self.global_position.x < 0:
		k_dir = 1
	else:
		k_dir = -1
	current_state = DAMAGE
	velocity = Vector2(k_dir, -1).normalized() * 300


func Ranged_attack():
	var player_pos: Vector2 = player.global_position
	var current_scene = get_tree().get_root().get_child(2)
	var Bullet = Enemy.PROJECTILE.instantiate()
	current_scene.add_child(Bullet)
	Bullet.global_position = marker.global_position
	Bullet.velocity = (Vector2(player_pos.x, player_pos.y - 50) - Bullet.global_position).normalized() * 250

func Melee_Attack():
	velocity.x += 250*direction

func _on_damage_body_entered(body):
	if body.is_in_group("player"):
		body.aply_damage(10, (Vector2(self.global_position.x - body.global_position.x, 1)).normalized())
