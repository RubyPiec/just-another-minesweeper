extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	Globals.level = 1
	Globals.currency = 0
	Globals.ownedItems = []
	Globals.inPhase2 = false
	Globals.clickedTiles = 0
	Globals.totalClickedTiles = 0
	Globals.lives = 1
	get_tree().change_scene_to_file("res://game.tscn")
	print("hi")
	pass # Replace with function body.
