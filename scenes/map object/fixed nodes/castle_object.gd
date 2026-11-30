extends MapObject



func _setup() -> void:

	var resource = AssetLoader._get_resource("fixed", "place_holder_castle.png", "png")

	var texture: Texture2D = resource as Texture2D
	sprite.texture = texture
	_setup_options_menu({
	"entra": func(): print("sono entrato al castello "),
	"combatti ": func(): GameManager.set_state(GameConstants.GameState.BATTLE),
	"esci": func(): print("sono uscito dal castello "),
	"blabblo": func(): print("questa è la funzione nuova")
})
