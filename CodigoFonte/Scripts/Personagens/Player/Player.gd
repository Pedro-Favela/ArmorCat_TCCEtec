extends CharacterBody2D

@export_category("Movimentação")
@export var SPEED: float = 150
@export var JUMP_VELOCITY: float = 300
@onready var current_scene = get_tree().get_root().get_child(2)
@onready var cam: Camera2D
var direction: float
var coyote_t = 0.5
var trapped = false

enum {
	ON,
	OFF
}
var Armadura: int = ON

enum {
	IDLE,
	DEATH,
	ATTACK,
	DAMAGE,
	DEACTIVATED
}
var current_state = IDLE

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var flip = false

func _ready():
	global_position = PlayerStats.CHECKPOINT
	cam = get_tree().get_root().get_child(2).get_node("Camera2D")
	if cam:
		cam.target = self
	

func aply_damage(damage: int, knockback: Vector2 = Vector2(0,0)):
	PlayerStats.HEALTH -= damage
	velocity = -knockback * 150
	velocity.y -= 150
	if PlayerStats.HEALTH <= 0:
		current_state = DEATH
		self.set_collision_mask_value(3, false)
		self.set_collision_layer_value(3, false)
		$AnimationPlayer.play("Morte")
		await $AnimationPlayer.animation_finished
		Transition.MudaDeCena(get_parent().scene_file_path,PlayerStats.CHECKPOINT, true)
	else:
		current_state = DAMAGE

func _process(_delta):
	if Input.is_action_just_pressed("ui_text_backspace"):
		if Armadura == ON:
			Armadura = OFF
		else:
			Armadura = ON

func _physics_process(delta):	
	if !is_on_floor():
		coyote_t -= delta
		velocity.y += gravity * delta
		if velocity.y > 600:
			velocity.y = 600
	else:
		coyote_t = 0.5
	
	
	
	velocity.x = move_toward(velocity.x, direction * SPEED, 15)
	if current_state == IDLE or current_state == ATTACK:
		if Input.is_action_just_pressed("ui_down") && trapped == false:
				global_position.y += 1
		direction = Input.get_axis("ui_left", "ui_right")
		if Input.is_action_just_pressed("ui_up") and !coyote_t <= 0:
			velocity.y = -JUMP_VELOCITY
			coyote_t = 0
		if direction == -1:
			flip = true
			$Sprite2D.offset.x = -9
			$Dano.position.x = -27
			if cam && cam.target == self:
				cam.cam_padding = move_toward(cam.cam_padding, -75, 5)
		elif direction == 1:
			flip = false
			$Sprite2D.offset.x = 9
			$Dano.position.x = 27
			if cam && cam.target == self:
				cam.cam_padding = move_toward(cam.cam_padding, 75, 5)
		$Sprite2D.flip_h = flip
	else:
		direction = 0
#	elif current_state != DAMAGE:
#		velocity.x = 0
	
	
	move_and_slide()
	anm_mov()
	
func anm_mov():
	match current_state:
		IDLE:
			if is_on_floor():
				if direction == 0:
					$AnimationPlayer.play("RESET")
				else:
					$AnimationPlayer.play("Run")
					$Sons.pitch_scale = randf_range(0.9,1.1);
			elif velocity.y < 0:
				$AnimationPlayer.play("Jump")
			elif velocity.y > 0:
				$AnimationPlayer.play("Fall")
			
			if Input.is_action_just_pressed("Attack"):
				current_state = ATTACK
		ATTACK:
			$AnimationPlayer.play("Attack")
			$BarraDeVida.CombatTimer = 5
			await $AnimationPlayer.animation_finished
			current_state = IDLE
		DAMAGE:
			$AnimationPlayer.play("Dano")
			await $AnimationPlayer.animation_finished
			current_state = IDLE
		DEACTIVATED:
			pass

func interact(backwards:bool = false):
	if backwards:
		$Interactable/AnimationPlayer.play_backwards("enter")
	else:
		$Interactable/AnimationPlayer.play("enter")
		await $Interactable/AnimationPlayer.animation_finished
		$Interactable/AnimationPlayer.play("idle")

func _on_dano_body_entered(body):
	if body.is_in_group("enemy"):
		body.aply_damage(10)
#		body.current_state = 5
	if body.is_in_group("projectile"):
		$Audio.pitch_scale = randf_range(0.9,1.1);
		$Audio.play()
		body.queue_free()
