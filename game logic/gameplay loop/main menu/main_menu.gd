extends Control


func _on_start_button_pressed() -> void:
	GameManager.set_state(GameConstants.GameState.WORLD_MAP)
