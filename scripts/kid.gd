extends CharacterBody2D
@onready var sprite = $Sprite2D
var jumps = 2
func _ready() -> void:
	$slamarea/CollisionShape2D.disabled = true
func _process(_delta: float) -> void:
	velocity.x = 600
	if is_on_floor():
		jumps = 2
	else:
		velocity.y += 20
	if Input.is_action_just_pressed("jump"):
		if jumps > 0:
			velocity.y -= 600
			jumps -= 1
	if Input.is_action_just_pressed("slam"):
		if not is_on_floor():
			velocity.y = 2000
			$slamarea/CollisionShape2D.disabled = false
			$slamarea/slamt.start()
	move_and_slide()
func _on_slamt_timeout() -> void:
	$slamarea/CollisionShape2D.disabled = true
