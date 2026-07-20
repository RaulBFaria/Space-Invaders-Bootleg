extends Area2D

class_name Laser
var speed = 500

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position.y -= speed * delta
