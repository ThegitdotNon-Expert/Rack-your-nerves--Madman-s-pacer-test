extends Button

var current := 1

func _on_next_pressed() -> void:
	current += 1
	if current == 2:
		$TextureRect.visible = false
		$TextureRect2.visible = true
	elif current == 3:
		$TextureRect2.visible = false
		$TextureRect3.visible = true
	elif current == 4:
		get_tree().change_scene_to_file("res://game.tscn")


func _on_prev_pressed() -> void:
	current -= 1
	if current == 0:
		current = 1
	elif current == 1:
		$TextureRect.visible = true
		$TextureRect2.visible = false
	elif current == 2:
		$TextureRect2.visible = true
		$TextureRect3.visible = false
