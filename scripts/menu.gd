extends Control
@onready var clicksound: AudioStreamPlayer2D = $clicksound
func _on_start_pressed() -> void:
	clicksound.play()
	await clicksound.finished
	get_tree().change_scene_to_file("res://scenes/lev1.tscn")


func _on_button_pressed() -> void:
	clicksound.play()
	$info2.hide()

func _on_info_pressed() -> void:
	clicksound.play()
	$info2.show()
