extends Camera2D

var target: Node2D
var cam_padding:float = 0
@export var movable:bool = true

func _ready():
	target = get_tree().get_first_node_in_group("player")
	if movable:
		limit_left = get_child(0).global_position.x
		limit_top = get_child(0).global_position.y
		limit_right = get_child(1).global_position.x
		limit_bottom = get_child(1).global_position.y

func _process(_delta):
	if target != null && movable:
		global_position = target.global_position + Vector2(cam_padding,-50)
		enabled = true
