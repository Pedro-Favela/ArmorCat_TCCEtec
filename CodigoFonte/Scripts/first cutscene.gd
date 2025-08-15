extends Control

var text_length:float = 0
var text_id = 0
var Text: Array = ["Em um arquipélago, havia uma ilha que se responsabilizava por todos os condimentos e temperos da região, aqueles que davam gosto para as coisas de vários sentidos.",
"Ali havia um rei, alguém tirano que proibia e temia a vinda de forasteiros até a Ilha dos condimentos e o cultivo de religiões, desativando o cais e confiscando todos os símbolos religiosos do povo.",
"Estas e outras decisões levaram o local a perecer por completo, o solo secou, as minas fecharam e as plantações murcharam, o que um dia foi um local próspero se tornou por todo um período uma prisão para os moradores.",
"Até que tropas de ilhas vizinhas chegaram para tomar as rédeas, dando um golpe de estado e tomando conta da ilha, por sua vez. Ninguém fez perguntas, apenas agradeceram pela prosperidade que houve após tudo.",
"Infelizmente, nem tudo foram flores para os moradores da Ilha dos Condimentos. Meses após o acontecimento, a ilha voltou a exportar condimentos e minerais para as ilhas vizinhas e recebendo recursos de tais, mas um mistério começou a assolar o local",
"De pouco em pouco, pessoas começaram a desaparecer de vista e deixaram perguntas para trás, o medo e a curiosidade estavam assombrando a todos, principalmente aqueles que foram deixados para trás por estas pessoas."]

func _ready():
	update_text()

func _input(event):
	if (Input.is_action_just_pressed("Action") or (event is InputEventKey and event.pressed and event.keycode == KEY_SPACE)):
		if get_node("RichTextLabel").visible_ratio != 1:
			get_node("RichTextLabel").visible_ratio = 1
		else:
			text_id += 1
			if text_id <= Text.size():
				update_text()
		text_length = 0
	pass

func update_text():
	if text_id >= Text.size():
		Transition.MudaDeCena(0,PlayerStats.CHECKPOINT)
		return
	$AnimationPlayer.play(str(text_id + 1))
	get_node("RichTextLabel").visible_ratio = 0
	get_node("RichTextLabel").text = Text[text_id]
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if get_node("RichTextLabel").visible_ratio != 1:
		text_length += 0.5
		get_node("RichTextLabel").visible_characters = text_length
#		if (text_length/0.1)/10 == int(text_length):
#			print("foi")
#			$AudioStreamPlayer.pitch_scale = 0.7
#			$AudioStreamPlayer.play()
