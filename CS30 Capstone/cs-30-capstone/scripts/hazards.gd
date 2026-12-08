extends TileMapLayer

@onready var player = get_tree().get_first_node_in_group("Player")

func _process(_delta: float) -> void:
	if player == null:
		return

	var tile_position = local_to_map(to_local(player.global_position))

	if get_cell_source_id(tile_position) != -1:
		print("Dead")
