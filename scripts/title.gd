extends Control

var pulse_dir := 1.0

func _process(delta):
    var lbl := $PressKey
    lbl.modulate.a += pulse_dir * delta * 0.6
    if lbl.modulate.a > 1.0 or lbl.modulate.a < 0.4:
        pulse_dir *= -1

func _unhandled_input(event):
    if event.is_pressed():
        get_tree().change_scene_to_file("res://scenes/MissionSelect.tscn")
