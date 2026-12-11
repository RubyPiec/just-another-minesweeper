extends Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
		if get_parent().texture == load("res://textures/unclicked tile.png"):
			get_parent().texture = load("res://textures/flagged tile.png")
		elif get_parent().texture == load("res://textures/flagged tile.png"):
			get_parent().texture = load("res://textures/unclicked tile.png")
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if get_parent().texture == load("res://textures/flagged tile.png"):
			return
		# print(self.get_parent().name)
		var strCoords = self.get_parent().name.split(' ').slice(1) # this might be bad practice
		var coords = [int(strCoords[0]), int(strCoords[1])]
		Globals.clickedTiles = Globals.clickedTiles+1
		if Globals.clickedTiles == 1:
			get_parent().get_parent().find_child("Board").generateBoard(Globals.determineSize()[0],Globals.determineSize()[1],0.15,coords,1)
		# print("yoo im clicked")
		get_parent().texture = load("res://textures/clicked tile error.png")
		var texturePath = "res://textures/clicked tile error.png"
		match Globals.board[coords[0]][coords[1]]:
			"X": 
				texturePath = "res://textures/clicked tile mine.png"
			"x":
				texturePath = "res://textures/clicked tile halfmine.png"
			0.5:
				texturePath = "res://textures/clicked tile half.png"
			1.0:
				texturePath = "res://textures/clicked tile 1.png"
			1.5:
				texturePath = "res://textures/clicked tile 1andhalf.png"
			2.0:
				texturePath = "res://textures/clicked tile 2.png"
			2.5:
				texturePath = "res://textures/clicked tile 2andhalf.png"
			3.0:
				texturePath = "res://textures/clicked tile 3.png"
			4.0:
				texturePath = "res://textures/clicked tile 4.png"
			5.0:
				texturePath = "res://textures/clicked tile 5.png"
			6.0:
				texturePath = "res://textures/clicked tile 6.png"
			null:
				var unclickedTile = load("res://textures/unclicked tile.png")
				for i in Globals.getNeighbors(coords,1):
					if Globals.isInbounds(i) and i!=coords: # Filters out the coordinates not worth checking
						if str(Globals.board[i[0]][i[1]]) != "X" and Globals.nodeBoard[i[0]][i[1]].texture == unclickedTile:
							Globals.nodeBoard[i[0]][i[1]].get_children()[0]._input_event(_viewport, event, _shape_idx)
				texturePath = "res://textures/clicked tile empty.png"
		get_parent().texture = load(texturePath)
		if Globals.clickedTiles == Globals.safeTiles:
			print("WIN!")
			get_tree().change_scene_to_file("res://shop.tscn")
			Globals.clickedTiles = 0
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
