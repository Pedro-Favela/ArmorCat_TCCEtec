extends Area2D
class_name Interactables

var dentro:bool = false
var interacted:bool = false

func _ready():
	self.body_entered.connect(OnBodyEntered)
	self.body_exited.connect(OnBodyExited)

func _input(_event):
	if Input.is_action_just_pressed("Action") && PlayerStats.interaction_timer <= 0 && dentro == true:
			if interacted == false:
				interaction()
			interacted = true
#			OnBodyExited(get_tree().get_first_node_in_group("player"))

func OnBodyEntered(body):
	if body.name == "Player":
		body.interact()
		dentro = true

func OnBodyExited(body):
	if body.name == "Player" && dentro == true:
		body.interact(true)
		dentro = false
		interacted = false

func end_interaction(delete_obj = null):
	interacted = false
	if delete_obj:
		delete_obj.queue_free()

func interaction():
	pass
