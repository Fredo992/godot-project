extends Node

const GS = GameConstants.GameState

signal state_changed(new_state: GameConstants.GameState)

var current_state: GameConstants.GameState = GS.MENU
var map_cache: Array[Node] = []


func set_state(new_state: GameConstants.GameState) -> void:
	if new_state == current_state:
		return

	current_state = new_state
	state_changed.emit(current_state)


func save_map_cache(cached_maps: Array[Node]) -> void:
	map_cache = cached_maps


func _change_scene(scene_path: String) -> void:
	var result: Error = get_tree().change_scene_to_file(scene_path)
	if result != OK:
		push_error("Errore nel caricamento della scena: %s" % scene_path)
