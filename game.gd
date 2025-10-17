extends Node3D


var health = 10

const PLAYER = preload("uid://dffei6imxqik0")
#const BULLET = preload("uid://dgeds8jfa4ott")

@export var bullet_scene: PackedScene

@onready var player_spawner: MultiplayerSpawner = $OnlineEntities/PlayerSpawner
@onready var bullet_spawner: MultiplayerSpawner = $OnlineEntities/BulletSpawner
@onready var connection_manager: ConnectionManager = $CanvasLayer/ConnectionManager

func _ready() -> void:
	connection_manager.begin_game.connect(_begin_game)
	SignalB.fire_weapon.connect(_fire_weapon)
	
	player_spawner.spawn_function = _spawn_player
	#bullet_spawner.spawn_function = _spawn_bullet

func _spawn_player(authority_pid: int) -> Player:
	var player = PLAYER.instantiate()
	player.name = str(authority_pid)
	var spawn_pos_x = randi_range(1, 10)
	var spawn_pos_z = randi_range(1, 10)
	player.position = Vector3(spawn_pos_x, 0, spawn_pos_z)
	return player

#func _spawn_bullet(data: Array[Vector3]) -> Bullet:
#func _spawn_bullet(authority_pid: int) -> Bullet:
	#var bullet: Bullet = bullet_scene.instantiate()
	#bullet.position = data[0]
	#bullet.direction = data[1]
	#bullet.position = Vector3(0, 0, 0)
	#bullet.direction = Vector3(0, 0, 0)
	#return bullet
	
	#var player = PLAYER.instantiate()
	#return player

func _begin_game() -> void:
	if multiplayer.get_unique_id() == 1:
		print("This gets called once")
		
		player_spawner.spawn(1)
		
		for peer in multiplayer.get_peers():
			player_spawner.spawn(peer)

func _fire_weapon(pos: Vector3, direction: Vector3) -> void:
	pass
	#bullet_spawner.spawn(1)
	#bullet_spawner.spawn([pos, direction])
