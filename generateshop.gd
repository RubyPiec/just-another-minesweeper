extends Sprite2D


func _ready() -> void:
	match Globals.getShopType():
		"mines":
			self.texture = load("res://textures/shop/minessign.png")
		"upgrades":
			self.texture = load("res://textures/shop/shopsign.png")
		"problems":
			self.texture = load("res://textures/shop/problemssign.png")


func _process(delta: float) -> void:
	pass
