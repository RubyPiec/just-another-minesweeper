extends Sprite2D


func _ready() -> void:
	get_parent().find_child("CurrencyText").text = str(int(Globals.currency))
	if "homingmine" in Globals.ownedItems: # It's here too :)
		var homingminescene = preload("res://homingmine.tscn")
		var homingmine = homingminescene.instantiate()
		get_parent().add_child.call_deferred(homingmine)
	match Globals.getShopType():
		"mines":
			self.texture = load("res://textures/shop/minessign.png")
		"upgrades":
			self.texture = load("res://textures/shop/shopsign.png")
		"problems":
			self.texture = load("res://textures/shop/problemssign.png")


func _process(delta: float) -> void:
	pass
