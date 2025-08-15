extends Area2D

var active: bool = false
var inside: bool = false
@onready var cam = get_tree().get_root().get_child(2).get_node("Camera2D")

func _on_body_entered(body):
	if body.is_in_group("player") && cam:
		cam.cam_padding = 0
		cam.target = get_node("Marker2D")
		var zoom = get_tree().create_tween()
		zoom.tween_property(cam,"zoom",Vector2(2,2),1).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_body_exited(body):
	if body.is_in_group("player") && cam:
		cam.target = get_tree().get_first_node_in_group("player")
		var zoom = get_tree().create_tween()
		zoom.tween_property(cam,"zoom",Vector2(2.5,2.5),1).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)


