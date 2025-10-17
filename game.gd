extends Node3D


const PLAYER = preload("uid://dffei6imxqik0")
#const BULLET = preload("uid://dgeds8jfa4ott")
const SERVER_ID = 1

#@export var bullet_scene: PackedScene

@onready var player_spawner: MultiplayerSpawner = $OnlineEntities/PlayerSpawner
@onready var connection_manager: ConnectionManager = $CanvasLayer/ConnectionManager

func _ready() -> void:
	connection_manager.begin_game.connect(_begin_game)
	#SignalB.fire_weapon.connect(_fire_weapon)
	player_spawner.spawn_function = _spawn_player
	#bullet_spawner.spawn_function = _spawn_bullet

func _spawn_player(authority_pid: int) -> Player:
	var player = PLAYER.instantiate()
	player.name = str(authority_pid)
	var spawn_pos_x = randi_range(1, 10)
	var spawn_pos_z = randi_range(1, 10)
	player.position = Vector3(spawn_pos_x, 0, spawn_pos_z)
	return player

func _begin_game() -> void:
	if multiplayer.is_server():
		player_spawner.spawn(SERVER_ID)
		
		for peer in multiplayer.get_peers():
			player_spawner.spawn(peer)
