extends Node

var HEALTH: float = 100;
var LIVES: int = 7;
var DAMAGE = 10;
var CHECKPOINT: Vector2 = Vector2(55,558)

var interaction_timer = 0.3

func _ready():
	process_mode = PROCESS_MODE_ALWAYS

func _process(delta):
	if interaction_timer > 0:
		interaction_timer -= delta
