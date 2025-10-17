class_name ConnectionManager
extends Control

var peer = ENetMultiplayerPeer.new()

signal begin_game

@onready var hosting_port: LineEdit = %HostingPort
@onready var host_ip: LineEdit = %HostIP
@onready var joining_port: LineEdit = %JoiningPort

@onready var host_button: Button = %HostButton
@onready var join_button: Button = %JoinButton
@onready var start_game_button: Button = %StartGameButton

func _ready() -> void:
	host_button.pressed.connect(_host_button_pressed)
	join_button.pressed.connect(_join_button_pressed)
	start_game_button.pressed.connect(_start_game_button_pressed)
	
	multiplayer.peer_connected.connect(
		func (pid) -> void:
			print(str(pid) + " has connected | msg from " + str(multiplayer.get_unique_id()))
	)

func _host_button_pressed() -> void:
	peer.create_server(int(hosting_port.text))
	multiplayer.multiplayer_peer = peer

func _join_button_pressed() -> void:
	peer.create_client(host_ip.text, int(joining_port.text))
	multiplayer.multiplayer_peer = peer

func _start_game_button_pressed() -> void:
	
	start_game.rpc()

@rpc("call_local", "reliable")
func start_game() -> void:
	print("Starting game! - " + str(multiplayer.get_unique_id()))
	visible = false
	$"../HUD".visible = true
	begin_game.emit()
