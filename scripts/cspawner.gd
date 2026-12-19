extends Node2D
@export var cscenes: Array[PackedScene]
@export var player: CharacterBody2D
@export var ks: PackedScene
@export var vends: PackedScene
var nspawn = -576.0
var cspawned = 0
var limit = 50
func _ready():
	get_tree().paused = false
	for i in range(3):
		spawnchunk()
func _process(_delta: float) -> void:
	if cspawned != limit:
		if player.global_position.x + 2000 > nspawn:
			spawnchunk()
	if cspawned % 10 == 0 and cspawned != limit:
		vendspawn()
	if cspawned == limit:
		win()
func spawnchunk():
	var chunk = cscenes.pick_random().instantiate()
	chunk.global_position.x = nspawn
	add_child(chunk)
	nspawn += 1152
	cspawned += 1
func vendspawn():
	var vend = vends.instantiate()
	vend.global_position.x = nspawn
	add_child(vend)
func win():
	var kitchen = ks.instantiate()
	kitchen.global_position.x = nspawn - 1152
	add_child(kitchen)
