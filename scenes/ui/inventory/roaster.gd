extends Node

func _on_button_pressed_exit():
	print("CLICK")
	GameManager.set_state(GameConstants.GameState.WORLD_MAP)
