extends Control

var mission_index := 0
var missions := [
    "Mission 1: Congrats on your first mission",
    "Mission 2: You're getting good soldier. Keep up the good work",
    "Mission 12: You did it private. We've beat the last of them"
]

func _ready():
    update_label()

func _unhandled_input(event):
    if event.is_action_pressed("ui_left"):
        mission_index = max(mission_index - 1, 0)
        update_label()
    elif event.is_action_pressed("ui_right"):
        mission_index = min(mission_index + 1, missions.size() - 1)
        update_label()
    elif event.is_action_pressed("ui_accept"):
        get_tree().change_scene_to_file("res://scenes/Stage.tscn")

func update_label():
    $MissionLabel.text = missions[mission_index]
