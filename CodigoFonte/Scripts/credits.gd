extends Node

var timer = 0

func _ready():
	print($Sprite2D.position.x)
	print(get_viewport().get_visible_rect().size.x/2.5)

func _process(delta):
	if timer > 0:
		timer -= delta
		var tween = get_tree().create_tween()
		tween.tween_property($skip,"modulate",Color(1, 1, 1, 1),0.2)
	else:
		var tween = get_tree().create_tween()
		tween.tween_property($skip,"modulate",Color(1, 1, 1, 0),0.2)
	$Sprite2D.position.x = get_viewport().get_visible_rect().size.x/2.5

func _input(event):
	if (Input.is_action_just_pressed("Action") or (event is InputEventKey and event.pressed and event.keycode == KEY_SPACE)):
		if timer > 0:
			Transition.MudaDeCena(5,PlayerStats.CHECKPOINT)
		else:
			timer = 3

func voltarparaomenu():
	Transition.MudaDeCena(5,PlayerStats.CHECKPOINT)
