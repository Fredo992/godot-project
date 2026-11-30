extends Node2D

const GS = GameConstants.GameState

var scene_by_state: Dictionary[GameConstants.GameState, PackedScene] 
var _current_scene: Node = null


func _ready() -> void:
	_setup_scenes()
	GameManager.state_changed.connect(_on_state_changed)
	change_scene()


func _setup_scenes() -> void:
	var menu_res := AssetLoader._get_resource("main menu", "main_menu.tscn") as PackedScene
	if menu_res != null:
		scene_by_state[GS.MENU] = menu_res

	var world_map_res := AssetLoader._get_resource("world map", "WorldMap.tscn") as PackedScene
	if world_map_res != null:
		scene_by_state[GS.WORLD_MAP] = world_map_res
	
	var roaster := AssetLoader._get_resource("inventory","roaster.tscn") as PackedScene
	if roaster != null:
		scene_by_state[GS.ROASTER] = roaster
	
	var battleground := AssetLoader._get_resource("battle screen", "battlescreen.tscn") as PackedScene
	if battleground != null:
		scene_by_state[GS.BATTLE] = battleground
	
func _on_state_changed(_new_state: GameConstants.GameState) -> void:
	change_scene()


func change_scene() -> void:
	if is_instance_valid(_current_scene):
		_current_scene.queue_free()
		_current_scene = null

	var packed_scene: PackedScene = scene_by_state.get(GameManager.current_state)
	if packed_scene == null:
		push_warning("Nessuna scena impostata per lo stato: %s" % GameManager.current_state)
		return

	var instance: Node = packed_scene.instantiate()
	
	if instance == null:
		return

	add_child(instance)
	_current_scene = instance
