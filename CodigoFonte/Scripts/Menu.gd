extends Control

@onready var current_menu = get_node("Main")
@onready var pointer = current_menu.get_node("Pointer")
var btns:Dictionary = {}
var btn_id:int = 0
var press_timer:float = 0.3

func _process(delta):
	press_timer -= delta
	

func _ready():
	update_btns()

func update_btns():
	btns = {}
	btn_id = 0
	for child in current_menu.get_node("Buttons").get_children():
		if child is Button:
			child.pressed.connect(pressed.bind(child))
			child.mouse_entered.connect(hover.bind(child))
			btns[btn_id] = child
			btn_id += 1
			
	btn_id = 0
	update_pointer(btns[0])


	

func update_pointer(btn):
	current_menu.get_node("Pointer").position = btn.position + Vector2(-20,27)
	for id in btns:
		if "[wave]" in btns[id].get_child(0).text:
			btns[id].get_child(0).text = btns[id].get_child(0).text.right(btns[id].get_child(0).text.length() - 6)
	btn.get_child(0).text = "[wave]" + btn.get_child(0).text

func _input(event):
	if event.is_action_pressed("ui_up"):
		if btn_id > 0:
			btn_id -= 1
			update_pointer(btns[btn_id])
	if event.is_action_pressed("ui_down"):
		if btn_id < btns.size()-1:
			btn_id += 1
			update_pointer(btns[btn_id])
	if event.is_action_pressed("Action") && press_timer < 0:
		press_timer = 0.3
		btns[btn_id].pressed.emit()

func hover(btn):
	btn_id = 0
	for i in current_menu.get_node("Buttons").get_children():
		if i is Button && i.name == btn.name:
			btn_id = i.get_index()
	update_pointer(btns[btn_id])

func pressed(btn):
	if $Cat/Cat.texture.resource_path == "res://Assets/Imagens/UI/Cat_Sleeping.png":
		match btn.name:
			#Main menu buttons
			"Start":
				Transition.Boss_Stats["Corsário"] = true
				Transition.Enemy_Stats.clear()
				Input.warp_mouse(Vector2(0,0))
				Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
				if !($AnimationPlayer.current_animation == "Waking_up"):
					$AnimationPlayer.play("Waking_up")
					await $AnimationPlayer.animation_finished
					Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
					Transition.MudaDeCena(4,Vector2(55,558))
			"Options":
				$Layout.play("EnterSettings")
				current_menu = get_node("Settings")
				update_btns()
			"Levels":
				$Layout.play("EnterLevels")
				current_menu = get_node("Levels")
				update_btns()
			"Quit":
				get_tree().quit()
			
			#Level selection buttons
			"Level1":
				Transition.MudaDeCena(0,Vector2(55,558))
			"Level2":
				Transition.MudaDeCena(1,Vector2(557,304))
			"Level3":
				Transition.MudaDeCena(2,Vector2(1195,241))
			"Level4":
				Transition.MudaDeCena(3,Vector2(165,402))
			"Back":
				$Layout.play_backwards("Enter"+current_menu.name)
				current_menu = get_node("Main")
				update_btns()
		

