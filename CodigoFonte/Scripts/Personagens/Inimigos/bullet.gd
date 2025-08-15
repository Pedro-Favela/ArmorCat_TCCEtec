extends CharacterBody2D

var tilemap: TileMap
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")/4
@export var damage = 10

func _physics_process(delta):
	velocity.y += gravity * delta
	move_and_slide()


func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()

func _on_area_2d_body_entered(body):
	if body.is_in_group("player"):
		body.aply_damage(damage, (Vector2(self.global_position.x - body.global_position.x, 1)).normalized())
		queue_free()
	elif !body.is_in_group("projectile"):
		if $AnimationPlayer:
			velocity = Vector2.ZERO
			gravity = 0
			$Sprite2D.position.y -= 5
			$AnimationPlayer.play("BREAK")
			await $AnimationPlayer.animation_finished
		queue_free()
	
