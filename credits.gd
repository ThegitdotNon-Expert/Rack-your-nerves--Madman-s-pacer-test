extends Control

func _ready() -> void:
	for i in range(25):
		$Label.visible_characters += 1
		await get_tree().create_timer(0.1).timeout
	await get_tree().create_timer(1.5).timeout
	var tweenawayw = $Label.create_tween()
	tweenawayw.tween_property($Label, "modulate", Color(1.0, 1.0, 1.0, 0.0), 0.4)
	var tweenin = $Thegoat.create_tween()
	tweenin.tween_property($Thegoat, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.8)
	for i in range(7):
		$Label2.visible_characters += 1
		await get_tree().create_timer(0.2).timeout
	await get_tree().create_timer(1.5).timeout
	var tweenaway = $Label2.create_tween()
	tweenaway.tween_property($Label2, "modulate", Color(1.0, 1.0, 1.0, 0.0), 2)
	await get_tree().create_timer(2.5).timeout
	var twenin = $Label3.create_tween()
	twenin.tween_property($Label3, "modulate", Color(1.0, 1.0, 1.0, 1.0), 1)
	await get_tree().create_timer(2).timeout
	var fintween = $Sprite2D.create_tween()
	fintween.tween_property($Sprite2D, "modulate", Color(), 1)
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://titlescreen.tscn")
