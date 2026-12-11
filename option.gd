extends TextureButton


var availableOptions = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Initialize options
	if self.name == 'Option2': # ...but only if you're option2. yes i know this is a really scuffed way to do it and i should probably put this in a different file but like that can happen later and stuff
		var shopType = Globals.getShopType()
		availableOptions = []
		for i in Globals.shops[shopType]:
			if i["requirement"].call() and i["id"] not in Globals.ownedItems:
				availableOptions.append(i)
		print(availableOptions)
		match availableOptions.size():
			1:
				print(1)
				get_parent().find_child("Option1").visible = false
				get_parent().find_child("Option3").visible = false
			2: 
				print(2)
				get_parent().find_child("Option2").visible = false
			3:
				print("here i will be shuffling the list.")
			_:
				print("here i will be randomizing which options it shows.")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_down() -> void:
	availableOptions = get_parent().find_child("Option2").availableOptions 
	# option 2 is the only one with the actual data lmao so everything has to get it from there
	print(availableOptions)
	pass # Replace with function body.
	
