extends Area2D

func _on_body_entered(body):
	if body.is_in_group("player"):
		PlayerStats.CHECKPOINT = Vector2(-394,255)
		Transition.SaveData()
		body.current_state = 4
		body.get_node("AnimationPlayer").play("RESET")
		body.trapped = true
		body.get_node("BarraDeVida").CombatTimer = 0
		get_parent().get_node("Corsário/AnimationPlayer").play("Start")
		Transition.get_node("AnimationPlayer").play("cutscene")
		await get_parent().get_node("Corsário/AnimationPlayer").animation_finished
		Transition.get_node("AnimationPlayer").play_backwards("cutscene")
		await Transition.get_node("AnimationPlayer").animation_finished
		get_parent().get_node("Corsário").attack()
		body.current_state = 0
		queue_free()
