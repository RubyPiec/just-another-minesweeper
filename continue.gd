extends Button


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass


func _on_button_down() -> void:
	Globals.level = Globals.level + 1
	Globals.inPhase2 = false
	Globals.lives = 1
	if "defusal" in Globals.ownedItems:
		Globals.lives = Globals.lives + 1
	get_tree().change_scene_to_file("res://game.tscn")
	pass
