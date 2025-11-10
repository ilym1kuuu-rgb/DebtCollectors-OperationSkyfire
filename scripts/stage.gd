extends Node2D

var fuel := 100.0
var speed := 0.0
var altitude := 125.0
var gravity := 9.8
var is_in_space := false

func _process(delta):
    # Update HUD
    $FuelLabel.text = "Fuel: %d%%" % int(fuel)
    $SpeedLabel.text = "Speed: %d km/h" % int(speed)

    # Simulate gravity if in atmosphere
    if altitude < 225:
        speed -= gravity * delta
        if speed < 0: speed = 0
    else:
        speed -= gravity * 0.3 * delta

    # Consume fuel slowly
    if fuel > 0:
        fuel -= delta * 0.5
    else:
        speed -= gravity * delta * 0.5

    # Game over check
    if fuel <= 0 and speed <= 0:
        get_tree().change_scene_to_file("res://scenes/Outro.tscn")
