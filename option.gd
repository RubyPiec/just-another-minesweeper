extends TextureButton


var availableOptions = []
var option
	
func _make_custom_tooltip(_for_text):
	var new_text = '[color="red"]hello i am here to placeholder.[/color]\nhi i am placeholder text.\n[font_size=30]hi[/font_size]'
	if Globals.getShopType()=="upgrades":
		new_text = '[font_size=30]%s[/font_size]\n%s\n\nCost: [color="#ffff00"]%s[/color]' % [option["name"],option["description"],option["cost"]]
	else:
		new_text = '[font_size=30]%s[/font_size]\n%s' % [option["name"],option["description"]]
	var label = RichTextLabel.new()
	label.bbcode_enabled = true
	label.custom_minimum_size = Vector2(320, 160)
	label.text = new_text
	return label

func _ready() -> void:
	# Initialize options
	var shopType = Globals.getShopType()
	if shopType != "upgrades":
		get_parent().find_child("Continue").visible = false
	else:
		get_parent().find_child("Continue").visible = true
	if self.name == 'Option2': # ...but only if you're option2. yes i know this is a really scuffed way to do it and i should probably put this in a different file but like that can happen later and stuff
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
				if shopType != "upgrades":
					get_parent().find_child("Continue")._on_button_down()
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
	if Globals.getShopType() == "upgrades":
		if option["cost"] <= Globals.currency and option["id"] not in Globals.ownedItems:
			Globals.ownedItems.append(option["id"])
			self.modulate = "#4f5200"
			Globals.currency -= option["cost"]
			get_parent().find_child("CurrencyText").text = str(int(Globals.currency))
	else:
		Globals.ownedItems.append(option["id"])
		get_parent().find_child("Continue")._on_button_down()
