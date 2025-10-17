class_name Bullet
extends Area3D

var direction: Vector3
const SPEED = 10

func _ready() -> void:
	get_tree().create_timer(3).timeout.connect(
		func(): queue_free()
	)

func _process(delta: float) -> void:
	position += direction * SPEED * delta
