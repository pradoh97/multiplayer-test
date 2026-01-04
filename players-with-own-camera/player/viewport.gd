class_name PlayerViewport extends SubViewportContainer

func add_player(player: Player):
	player.apply_remote_transform($Camera2D)
