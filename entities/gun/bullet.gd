class_name Bullet
extends Area3D

#var direction: Vector3
#const SPEED = 10
#
#func _ready() -> void:
	#look_at(direction)
#
#func _process(delta: float) -> void:
	#position += -transform.basis.z * SPEED * delta
