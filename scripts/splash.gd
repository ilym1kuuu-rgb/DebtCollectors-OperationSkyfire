extends Control

func _ready():
	print("Splash started!")
	await get_tree().create_timer(2.0).timeout
	print("Changing scene now...")
	get_tree().change_scene_to_file("res://scenes/Title.tscn")
