extends MultiplayerSpawner

@export var network_viewport: PackedScene
var viewport: PlayerViewport

func spawn_viewport(id: int) -> void:
	viewport = network_viewport.instantiate()
	# Node name is synchronized through MultiplayerSpawner, we can use this to set authority to the player.
	viewport.name = str(id)

	get_node(spawn_path).call_deferred("add_child", viewport)


func _on_player_spawn_spawned(player: Player):
	pass
	#spawn_viewport(player.name.to_int())
	#viewport.tree_entered.connect(func(): viewport.add_player(player))
