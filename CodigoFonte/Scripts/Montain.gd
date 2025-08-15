extends StaticBody2D

func _ready():
	if Transition.Boss_Stats["Corsário"] == false:
		get_node("TrocaDeCena/CollisionShape2D").disabled = false

