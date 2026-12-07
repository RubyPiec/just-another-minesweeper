extends Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		print(self.get_parent().name)
		var strCoords = self.get_parent().name.split(' ').slice(1) # this might be bad practice
		var coords = [int(strCoords[0]), int(strCoords[1])]
		Globals.clickedTiles = Globals.clickedTiles+1
		if Globals.clickedTiles == 1:
			get_parent().get_parent().find_child("Board").generateBoard(10,10,0.15,coords,3)
		print("yoo im clicked")
		var texturePath = "res://textures/clicked tile error.png"
		match Globals.board[coords[0]][coords[1]]:
			"X": 
				texturePath = "res://textures/clicked tile mine.png"
			1:
				texturePath = "res://textures/clicked tile 1.png"
			2:
				texturePath = "res://textures/clicked tile 2.png"
			3:
				texturePath = "res://textures/clicked tile 3.png"
			4:
				texturePath = "res://textures/clicked tile 4.png"
			5:
				texturePath = "res://textures/clicked tile 5.png"
			6:
				texturePath = "res://textures/clicked tile 6.png"
			null:
				if Globals.board[coords[0]][coords[1]+1] == null:
					var neighbor = get_parent().find_child("Tile " + str(coords[0]) + " " + str(coords[1]))
					if neighbor:
						neighbor.texturePath = "res://textures/clicked tile empty.png"
				texturePath = "res://textures/clicked tile empty.png"
		get_parent().texture = load(texturePath)
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
