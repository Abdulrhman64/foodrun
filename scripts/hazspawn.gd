extends Node2D
@onready var ball: Area2D = $ball
@onready var lego: Area2D = $lego
@onready var heli: Area2D = $heli
@onready var fan: Area2D = $fan
@onready var collb = ball.get_child(1)
@onready var colll = lego.get_child(1)
@onready var collh = heli.get_child(1)
@onready var collf = fan.get_child(1)
func _ready():
	var rand = randi_range(1, 7)
	ball.hide()
	collb.disabled = true
	lego.hide()
	colll.disabled = true
	heli.hide()
	collh.disabled = true
	fan.hide()
	collf.disabled = true
	if rand == 1:
		ball.show()
		collb.disabled = false
	elif rand == 2:
		lego.show()
		colll.disabled = false
	elif rand == 3:
		heli.show()
		collh.disabled = false
	elif rand == 4:
		fan.show()
		collf.disabled = false
	elif rand == 5:
		fan.show()
		collf.disabled = false
		ball.show()
		collb.disabled = false
	elif rand == 6:
		heli.show()
		collh.disabled = false
		lego.show()
		colll.disabled = false
	elif rand == 7:
		ball.show()
		collb.disabled = false
		lego.show()
		colll.disabled = false
