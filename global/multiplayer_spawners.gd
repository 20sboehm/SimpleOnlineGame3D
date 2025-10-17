extends Node

const BULLET = preload("uid://dgeds8jfa4ott")

@rpc("any_peer", "call_local")
func spawn_bullet(position, direction) -> void:
	var bullet: Bullet = BULLET.instantiate()
	bullet.position = position
	bullet.direction = direction
	get_tree().root.add_child(bullet)
