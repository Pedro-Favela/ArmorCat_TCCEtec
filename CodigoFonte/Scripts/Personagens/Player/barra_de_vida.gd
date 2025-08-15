extends CanvasLayer

var CombatTimer: float = 2
var em_combate: bool = false

func _ready():
#	$Lives.texture = load("res://Assets/Imagens/UI/lives/" + str(PlayerStats.LIVES) + ".png")
	print("res://Assets/Imagnes/UI/lives/" + str(PlayerStats.LIVES) + ".png")

func _process(delta):
	CombatTimer -= delta
	
	if PlayerStats.HEALTH != $Sprite2D/Progress.value:
		var tween = get_tree().create_tween()
		tween.tween_property($Sprite2D/Progress,"value", PlayerStats.HEALTH, 0.1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
		tween.tween_property($Sprite2D/Under,"value", PlayerStats.HEALTH, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
		CombatTimer = 5
		
	
	if !(CombatTimer > 0):
		var tween = get_tree().create_tween()
		tween.tween_property($Sprite2D,"modulate",Color(1,1,1,0),1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
		if CombatTimer <= -0.5:
			tween.parallel().tween_property($Lives,"modulate",Color(1,1,1,0),1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	else:
		var tween = get_tree().create_tween()
		tween.tween_property($Sprite2D,"modulate",Color(1,1,1,1),0.5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property($Lives,"modulate",Color(1,1,1,1),0.5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
