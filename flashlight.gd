extends Sprite2D


func _ready() -> void:
	if "flashlight" in Globals.ownedItems:
		self.visible = true
	else:
		self.visible = false
	pass

func _input(event):
	if event is InputEventMouseMotion:
		position = event.position-get_viewport().get_visible_rect().size/2

func _process(delta: float) -> void:
	pass
