extends Node2D

var velocity := Vector2.ZERO
var thrust := 200
var max_speed := 600
var altitude := 125

func _process(delta):
    var input_vector = Vector2.ZERO
    input_vector.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
    input_vector.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")

    velocity += input_vector * thrust * delta
    velocity = velocity.clamped(max_speed)

    position += velocity * delta

    # Clamp altitude range
    if position.y < 0: position.y = 0
    if position.y > 1080: position.y = 1080
