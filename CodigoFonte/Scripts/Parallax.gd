extends ParallaxBackground

var nuvens: ParallaxLayer
@export var speed: int = 10

func _ready():
	for child  in  get_children():
		if child.name.to_lower() == "nuvens":
			nuvens = child


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if nuvens:
		nuvens.motion_offset.x += speed*delta
