extends CharacterBody2D
@onready var camera: Camera2D = $Camera2D
@onready var sprite = $Sprite2D
@onready var intime: Timer = $intime
@onready var heart: TextureRect = $"../ui/regular/hearts/heart"
@onready var heart_2: TextureRect = $"../ui/regular/hearts/heart2"
@onready var heart_3: TextureRect = $"../ui/regular/hearts/heart3"
@onready var click: AudioStreamPlayer2D = $sounds/click
@onready var jump: AudioStreamPlayer2D = $sounds/jump
@onready var run: AudioStreamPlayer2D = $sounds/run

const HEART2 = preload("uid://bpnpj6vbmblyq")
const HEART = preload("uid://btl38ry8kpsqb")

var gravity = 20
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

	if life == 3:
		heart.texture = HEART
		heart_2.texture = HEART
		heart_3.texture = HEART
	elif life == 2:
		heart.texture = HEART2
	elif life == 1:
		heart_2.texture = HEART2
	elif life == 0:
		heart_3.texture = HEART2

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
			if not run.playing and not dead:
				run.play()
		else:
			run.stop()
			velocity.y += gravity
		if falling:
			$AnimationPlayer.play("fall")

		if Input.is_action_just_pressed("jump"):
			if jumps > 0:
				jump.play()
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
				$CPUParticles2D.restart()
				shake_camera()

	if Input.is_action_pressed("jump"):
		gravity = 10
	else:
		gravity = 20
	

	move_and_slide()

func _on_slamt_timeout() -> void:
	$slamarea/CollisionShape2D.disabled = true

func _on_hurtbox_area_entered(area: Area2D) -> void:

	if area.is_in_group("hazard"):
		life -= 1
		shake_camera()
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
	click.play()
	await click.finished
	get_tree().reload_current_scene()

func _on_pause_pressed() -> void:
	click.play()
	get_tree().paused = true
	$"../ui/pause".show()

func _on_intime_timeout() -> void:
	$hurtbox/CollisionShape2D.disabled = false

func _on_slamarea_area_entered(area: Area2D) -> void:
	if area.is_in_group("vend"):
		$"../ui/vend".show()
		get_tree().paused = true

func _on_speed_pressed() -> void:
	click.play()
	speed += 100
	$"../ui/vend".hide()
	get_tree().paused = false

func _on_heal_pressed() -> void:
	click.play()
	life = 3
	$"../ui/vend".hide()
	get_tree().paused = false

func _on_continue_pressed() -> void:
	click.play()
	get_tree().paused = false
	$"../ui/pause".hide()

func _on_menu_pressed() -> void:
	click.play()
	await click.finished
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/menu.tscn")


func shake_camera(amount := 6.0):
	var t = create_tween()
	t.tween_property(camera, "offset", Vector2(randf_range(-amount, amount), randf_range(-amount, amount)), 0.04)
	t.tween_property(camera, "offset", Vector2(randf_range(-amount, amount), randf_range(-amount, amount)), 0.04)
	t.tween_property(camera, "offset", Vector2.ZERO, 0.04)
