extends Area2D

var speed = 705

func _process(delta):
	var dir = Input.get_axis("ui_left", "ui_right")
	position.x += dir * speed * delta
	var halfWidth = 150
	position.x = clamp(position.x, halfWidth, get_viewport_rect().size.x - halfWidth)
