extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	match Globals.getShopType():
		"mines":
			self.texture = load("res://textures/shop/minessign.png")
		"upgrades":
			self.texture = load("res://textures/shop/shopsign.png")
		"problems":
			self.texture = load("res://textures/shop/problemssign.png")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
