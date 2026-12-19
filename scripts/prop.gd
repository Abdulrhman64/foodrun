extends StaticBody2D
func _ready():
	var rand = randi_range(0, 1)
	if rand == 0:
		$prop2.hide()
	else:
		$prop2.show()
