extends MultiplayerSpawner

@export var network_player: PackedScene
@export var player_viewport: PackedScene

func _ready() -> void:
	multiplayer.peer_connected.connect(spawn_player)


func spawn_player(id: int) -> void:
	if !multiplayer.is_server(): return

	var player: Player = network_player.instantiate()
	var viewport: PlayerViewport = player_viewport.instantiate()


	# Node name is synchronized through MultiplayerSpawner, we can use this to set authority to the player.
	player.name = str(id)
	get_node(spawn_path).call_deferred("add_child", player)
	$"../../..".add_child(viewport)
	viewport.add_player(player)
