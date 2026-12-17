extends Node2D
@export var cscenes: Array[PackedScene]
@export var player: CharacterBody2D
var nspawn = -576.0
func _ready():
	for i in range(3):
		spawm()
func _process(_delta: float) -> void:
	if player.global_position.x + 2000 > nspawn:
		spawm()
func spawm():
	var chunk = cscenes.pick_random().instantiate()
	chunk.global_position.x = nspawn
	add_child(chunk)
	nspawn += 1152
