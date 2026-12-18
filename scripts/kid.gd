extends CharacterBody2D

@onready var sprite = $Sprite2D
@onready var lifel: Label = $"../ui/regular/lifel"
@onready var intime: Timer = $intime

var falling = false
var speed = 600
var dead = false
var jumps = 2
var life = 3

func _ready() -> void:
	intime.start()
	$slamarea/CollisionShape2D.disabled = true

func _process(_delta: float) -> void:
	if life > 3:
		life = 3
	if life < 0:
		life = 0
	if speed > 1111:
		speed = 1111

	if life <= 0:
		velocity.x = 0
		dead = true
		$"../ui/death".show()

	if not dead:
		$"../ui/death".hide()
		velocity.x = speed
		if is_on_floor():
			falling = false
			jumps = 2
			$AnimationPlayer.play("run")
		else:
			velocity.y += 20
		if falling:
			$AnimationPlayer.play("fall")

		if Input.is_action_just_pressed("jump"):
			if jumps > 0:
				falling = true
				velocity.y -= 600
				jumps -= 1

		if Input.is_action_just_pressed("slam"):
			if not is_on_floor():
				falling = false
				$AnimationPlayer.play("gslam")
				velocity.y = 2000
				$slamarea/CollisionShape2D.disabled = false
				$slamarea/slamt.start()

	lifel.text = "Life: " + str(life)
	move_and_slide()

func _on_slamt_timeout() -> void:
	$slamarea/CollisionShape2D.disabled = true

func _on_hurtbox_area_entered(area: Area2D) -> void:

	if area.is_in_group("hazard"):
		life -= 1
		$hurtbox/CollisionShape2D.set_deferred("disabled", true)
		intime.start()
		var t = create_tween()
		t.set_loops(11)
		t.tween_property($Sprite2D, "modulate:a", 0.2, 0.1)
		t.tween_property($Sprite2D, "modulate:a", 2.25, 0.1)

	if area.is_in_group("win"):
		$"../ui/win".show()
		get_tree().paused = true

func _on_button_pressed() -> void:
	get_tree().reload_current_scene()

func _on_pause_pressed() -> void:
	get_tree().paused = not get_tree().paused

func _on_intime_timeout() -> void:
	$hurtbox/CollisionShape2D.disabled = false

func _on_slamarea_area_entered(area: Area2D) -> void:
	if area.is_in_group("vend"):
		$"../ui/vend".show()
		get_tree().paused = true

func _on_speed_pressed() -> void:
	speed += 50
	$"../ui/vend".hide()
	get_tree().paused = false

func _on_heal_pressed() -> void:
	life = 3
	$"../ui/vend".hide()
	get_tree().paused = false
