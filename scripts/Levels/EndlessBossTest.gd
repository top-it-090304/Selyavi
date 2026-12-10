extends "res://scripts/EndlessMode.gd"

@export_file("*.tscn") var test_map_path: String

func _start_next_wave():
	if wave_number == 0:
		wave_number = BOSS_WAVE_INTERVAL
		_load_map(test_map_path)
	else:
		super._start_next_wave()

func _load_map(path: String):
	await super._load_map(path)
	var player = get_tree().get_first_node_in_group("players")
	if player and is_instance_valid(_current_map_node):
		var marker = _current_map_node.get_node_or_null("PlayerStart")
		if marker:
			player._start_position = marker.global_position
