extends Node2D

const meteorScene = preload("res://scenes/meteor.tscn")

var spawnInterval = 0.2
var timer = 0

func _spawnMeteor():
	var m = meteorScene.instantiate()
	m.position = Vector2(randf_range(30, get_viewport_rect().size.x - 30), -20)
	add_child(m)

func _process(delta):
	timer += delta
	if timer >= spawnInterval:
		timer = 0
		_spawnMeteor()
