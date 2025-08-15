extends Interactables

var NPC_id = "FerreiroAmarrado"

#func _ready():
#	$AnimationPlayer.play()

func interaction():
	var dialogue = load("res://Cenas/DialogueV1.tscn")
	var d_instance = dialogue.instantiate()
	add_child(d_instance)
