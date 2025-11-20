extends Node

signal new_player(id: int)

const PORT := 6969

var player_list: Array[int] = []

func _ready() -> void:
	multiplayer.peer_connected.connect(_on_peer_connected)

func _on_peer_connected(id: int) -> void:
	player_list.push_back(id)
	new_player.emit(id)
	
	if multiplayer.is_server():
		learn_players.rpc_id(id, player_list)

@rpc("reliable")
func learn_players(new_player_list: Array[int]) -> void:
	for player in new_player_list:
		if not player in player_list:
			player_list.push_back(player)
			new_player.emit(player)

func start_server() -> void:
	var peer = ENetMultiplayerPeer.new()
	peer.create_server(PORT)
	multiplayer.multiplayer_peer = peer
	
	player_list = [multiplayer.get_unique_id()]
	new_player.emit(multiplayer.get_unique_id())

func join_server() -> void:
	var peer = ENetMultiplayerPeer.new()
	peer.create_client("localhost", PORT)
	multiplayer.multiplayer_peer = peer

@rpc("call_local", "reliable")
func start_game() -> void:
	get_tree().change_scene_to_file("res://world.tscn")
