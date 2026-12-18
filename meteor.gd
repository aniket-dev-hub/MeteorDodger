extends Area2D

var speed = 609

func _process(delta):
	position.y += speed * delta
	if position.y > get_viewport_rect().size.y + 45:
		queue_free()

func areaEntered(area):
	if area.is_in_group("player"):
		get_tree().reload_current_scene()
