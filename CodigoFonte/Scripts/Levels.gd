extends Control

@onready var pointer = get_node("TextureRect/Pointer")
var btns:Dictionary = {}
var i = 0
var pressed = false
var int_timer = 0.3

func _ready():
	for child in get_node("TextureRect").get_children():
		if child is Button:
			btns[i] = child
			i += 1
	i = 0;
	update_pointer_position()

func _input(event):
	if event.is_action_pressed("ui_down"):
		update_pointer_position(-1)
	if event.is_action_pressed("ui_up"):
		update_pointer_position(1)
	if event.is_action_pressed("Action") && int_timer < 0:
		btns[i].pressed.emit()
		int_timer = 0.3
	
	

func update_pointer_position(direction:int = 0):
	if "[wave]" in btns[i].get_child(0).text:
		btns[i].get_child(0).text = btns[i].get_child(0).text.right(btns[i].get_child(0).text.length() - 6)
	if direction < 0:
		if i < btns.size() - 1:
				i += 1
	elif direction > 0:
		if i > 0:
				i -= 1
	
	btns[i].get_child(0).text = "[wave]" + btns[i].get_child(0).text

func _process(delta):
	pointer.global_position = btns[i].global_position + Vector2(-17,27)
	int_timer -= delta


func _on_start_mouse_entered():
	if "[wave]" in btns[i].get_child(0).text:
		btns[i].get_child(0).text = btns[i].get_child(0).text.right(btns[i].get_child(0).text.length() - 6)
	i = 0
	update_pointer_position()
func _on_options_mouse_entered():
	if "[wave]" in btns[i].get_child(0).text:
		btns[i].get_child(0).text = btns[i].get_child(0).text.right(btns[i].get_child(0).text.length() - 6)
	i = 1
	update_pointer_position()
func _on_levels_mouse_entered():
	if "[wave]" in btns[i].get_child(0).text:
		btns[i].get_child(0).text = btns[i].get_child(0).text.right(btns[i].get_child(0).text.length() - 6)
	i = 2
	update_pointer_position()
func _on_quit_mouse_entered():
	if "[wave]" in btns[i].get_child(0).text:
		btns[i].get_child(0).text = btns[i].get_child(0).text.right(btns[i].get_child(0).text.length() - 6)
	i = 3
	update_pointer_position()
func _on_back_mouse_entered():
	if "[wave]" in btns[i].get_child(0).text:
		btns[i].get_child(0).text = btns[i].get_child(0).text.right(btns[i].get_child(0).text.length() - 6)
	i = 4
	update_pointer_position()


func _on_start_pressed():
	if pressed == false:
		Transition.MudaDeCena(0,Vector2(55,558))
	pressed = true
#	get_tree().paused = false
func _on_options_pressed():
	if pressed == false:
		Transition.MudaDeCena(1,Vector2(557,304))
	pressed = true
#	get_tree().paused = false
func _on_levels_pressed():
	if pressed == false:
		Transition.MudaDeCena(2,Vector2(1195,241))
	pressed = true
#	get_tree().paused = false
func _on_quit_pressed():
	if pressed == false:
		Transition.MudaDeCena(3,Vector2(165,402))
	pressed = true
#	get_tree().paused = false
func _on_back_pressed():
	$AnimationPlayer.play_backwards("enter")
	await $AnimationPlayer.animation_finished
	get_tree().paused = false
	



