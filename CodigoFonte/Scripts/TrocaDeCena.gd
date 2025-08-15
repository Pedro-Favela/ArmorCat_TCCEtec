extends Interactables

@export_enum("Beco",
	"Vila",
	"Cais",
	"Salinha",
	"Cutscene",
	"Menu",
	"Creds") var Stage_id: int
@export var Pos: Vector2

func interaction():
	Transition.MudaDeCena(Stage_id,Pos)
	queue_free()
