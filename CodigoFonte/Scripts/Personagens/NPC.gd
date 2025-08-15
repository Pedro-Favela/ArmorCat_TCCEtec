extends Sprite2D

@export_enum("Armazenador","Mineradora","Processador","Ferreiro","FerreiroAmarrado","Cultivador") var NPC_id: String
@onready var anim = $AnimationPlayer

func _ready():
	if NPC_id:
		anim.play(NPC_id + "/idle")
		if NPC_id == "Ferreiro" && Transition.Boss_Stats["Corsário"] == true:
			queue_free()
		elif (NPC_id == "FerreroAmarrado" or NPC_id == "Mineradora") && Transition.Boss_Stats["Corsário"] == false:
			queue_free()

func create_dialogue():
	var dialogue = load("res://Cenas/DialogueV1.tscn")
	var d_instance = dialogue.instantiate()
	add_child(d_instance)

func end_interaction(value = null):
	get_node("Area2D").end_interaction(value)
	
