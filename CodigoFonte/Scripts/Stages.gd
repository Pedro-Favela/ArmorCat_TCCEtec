extends Node
class_name Stages

func _ready():
	if self.name in Transition.Enemy_Stats:
		for child in get_children():
			if child.is_in_group("enemy"):
				if child.name in Transition.Enemy_Stats[self.name]:
					child.global_position = Transition.Enemy_Stats[self.name][child.name]["position"]
					if Transition.Enemy_Stats[self.name][child.name]["health"] <= 0:
						child.queue_free()
					else:
						child.Enemy.HEALTH = Transition.Enemy_Stats[self.name][child.name]["health"]
				else:
					child.queue_free()

