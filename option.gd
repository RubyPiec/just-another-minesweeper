extends TextureButton


var availableOptions = []
var option

func _ready() -> void:
	# Initialize options
	if self.name == 'Option2': # ...but only if you're option2. yes i know this is a really scuffed way to do it and i should probably put this in a different file but like that can happen later and stuff
		var shopType = Globals.getShopType()
		availableOptions = []
		for i in Globals.shops[shopType]:
			if i["requirement"].call() and i["id"] not in Globals.ownedItems:
				availableOptions.append(i)
		print(availableOptions)
		var optionNodes = [get_parent().find_child("Option1"), get_parent().find_child("Option2"), get_parent().find_child("Option3")]
		availableOptions.shuffle()
		match availableOptions.size():
			0:
				optionNodes[0].visible = false
				optionNodes[1].visible = false
				optionNodes[2].visible = false
			1:
				print(1)
				optionNodes[0].visible = false
				optionNodes[1].option = availableOptions[0]
				optionNodes[1].texture_normal = load(availableOptions[0]["texture"])
				optionNodes[2].visible = false
			2: 
				print(2)
				optionNodes[0].option = availableOptions[0]
				optionNodes[0].texture_normal = load(availableOptions[0]["texture"])
				optionNodes[1].visible = false
				optionNodes[2].option = availableOptions[1]
				optionNodes[2].texture_normal = load(availableOptions[1]["texture"])
			_:
				optionNodes[0].option = availableOptions[0]
				optionNodes[0].texture_normal = load(availableOptions[0]["texture"])
				optionNodes[1].option = availableOptions[1]
				optionNodes[1].texture_normal = load(availableOptions[1]["texture"])
				optionNodes[2].option = availableOptions[2]
				optionNodes[2].texture_normal = load(availableOptions[2]["texture"])
				# cant make every option choose its own texture because theres no guarantee option generates before that


func _process(delta: float) -> void:
	pass

func _on_button_down() -> void:
	if option["cost"] <= Globals.currency:
		print("money!")
