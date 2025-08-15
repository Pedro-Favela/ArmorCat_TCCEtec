extends Node
class_name Enemy_stats


@export var HEALTH: float
@export_subgroup("Distance settings")
@export var MAX_DISTANCE: float
@export var MIN_DISTANCE: float
@export var ATTACK_DISTANCE: Vector2
@export_subgroup("Attack type")
@export var RANGED:bool
@export var DAMAGE: float = 10

var PROJECTILE: PackedScene = preload("res://Cenas/Inimigos/bullet.tscn")
var SPEED: float

var patrol: float = 0
var rest:float = randi_range(2,4)


