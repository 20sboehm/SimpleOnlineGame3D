extends Node3D

const BULLET = preload("uid://dgeds8jfa4ott")

@onready var bullet_spawner: MultiplayerSpawner = $BulletSpawner

func _ready() -> void:
	bullet_spawner.spawn_function = _spawn_bullet
	bullet_spawner.set_multiplayer_authority(multiplayer.get_unique_id())


func _spawn_bullet(data: Dictionary) -> Bullet:
	var bullet = BULLET.instantiate()
	bullet.direction = data.direction
	bullet.position = data.position
	return bullet


@rpc("any_peer")
func spawn_bullet(data: Dictionary) -> void:
	if multiplayer.is_server():
		bullet_spawner.spawn(data)
