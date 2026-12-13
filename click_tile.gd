extends Area2D

func _ready() -> void:
	pass # Replace with function body.

func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
		if get_parent().texture == load("res://textures/unclicked tile.png"):
			get_parent().texture = load("res://textures/flagged tile.png")
		elif get_parent().texture == load("res://textures/flagged tile.png"):
			get_parent().texture = load("res://textures/unclicked tile.png")
			
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if get_parent().texture != load("res://textures/unclicked tile.png"):
			return
		# print(self.get_parent().name)
		var strCoords = self.get_parent().name.split(' ').slice(1) # this might be bad practice
		var coords = [int(strCoords[0]), int(strCoords[1])]
		Globals.clickedTiles = Globals.clickedTiles+1
		Globals.totalClickedTiles = Globals.totalClickedTiles+1
		if Globals.clickedTiles == 1:
			var unlockRadius = 1
			if "largerstart" in Globals.ownedItems:
				unlockRadius = 2
			get_parent().get_parent().find_child("Board").generateBoard(Globals.determineSize()[0],Globals.determineSize()[1],0.15,coords,unlockRadius)
		# print("yoo im clicked")
		get_parent().texture = load("res://textures/clicked tile error.png")
		var texturePath = "res://textures/clicked tile error.png"
		match Globals.board[coords[0]][coords[1]]:
			"X": 
				texturePath = "res://textures/clicked tile mine.png"
				Globals.kill()
			"x":
				texturePath = "res://textures/clicked tile halfmine.png"
				Globals.kill()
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
			3.5:
				texturePath = "res://textures/clicked tile 3andhalf.png"
			4.0:
				texturePath = "res://textures/clicked tile 4.png"
			4.5:
				texturePath = "res://textures/clicked tile 4andhalf.png"
			5.0:
				texturePath = "res://textures/clicked tile 5.png"
			5.5:
				texturePath = "res://textures/clicked tile 5andhalf.png"
			6.0:
				texturePath = "res://textures/clicked tile 6.png"
			6.5:
				texturePath = "res://textures/clicked tile 6andhalf.png"
			7.0:
				texturePath = "res://textures/clicked tile 7.png"
			8.0:
				texturePath = "res://textures/clicked tile 8.png"
			PI:
				texturePath = "res://textures/clicked tile pi.png"
			null:
				var unclickedTile = load("res://textures/unclicked tile.png")
				for i in Globals.getNeighbors(coords,1):
					if Globals.isInbounds(i) and i!=coords: # Filters out the coordinates not worth checking
						if str(Globals.board[i[0]][i[1]]) != "X" and Globals.nodeBoard[i[0]][i[1]].texture == unclickedTile:
							Globals.nodeBoard[i[0]][i[1]].get_children()[0]._input_event(_viewport, event, _shape_idx)
				texturePath = "res://textures/clicked tile empty.png"
		get_parent().texture = load(texturePath)
		if Globals.clickedTiles >= Globals.safeTiles:
			if not Globals.inPhase2:
				print("PHASE 2!")
				Globals.inPhase2 = true
				get_parent().get_parent().find_child("TimerText").visible = true
				
				# adds yellow overlay
				get_parent().get_parent().find_child("Yellow").z_index = 5
				get_parent().get_parent().find_child("CollectionTimer").start(Globals.getTimerDuration())
				
				# creates an exit
				Globals.exitCoords.shuffle()
				var exitCoords = Globals.exitCoords[0]
				Globals.nodeBoard[exitCoords[0]][exitCoords[1]].texture = load("res://textures/exit tile.png")

func _on_mouse_entered() -> void:
	var strCoords = self.get_parent().name.split(' ').slice(1) # this might be bad practice (yes this is copied code)
	var coords = [int(strCoords[0]), int(strCoords[1])]
	Globals.lastMouseHover = coords
	if Globals.inPhase2:
		if self.get_parent().texture.resource_path == "res://textures/exit tile.png":
			get_tree().change_scene_to_file("res://shop.tscn")
			Globals.clickedTiles = 0
			print("LEAVE")
			return
		if typeof(Globals.board[coords[0]][coords[1]]) == TYPE_FLOAT:
			var gainAmount = Globals.board[coords[0]][coords[1]]
			if "payraise" in Globals.ownedItems:
				gainAmount = gainAmount * 1.25
			Globals.currency = Globals.currency + gainAmount
			Globals.board[coords[0]][coords[1]]=null
			get_parent().texture = load("res://textures/clicked tile empty.png")
		else:
			match Globals.board[coords[0]][coords[1]]:
				"X": 
					Globals.kill()
				"x":
					Globals.kill()
				_:
					pass
		get_parent().get_parent().find_child("CurrencyText").text = str(int(Globals.currency))

func _process(delta: float) -> void:
	if "movement" in Globals.ownedItems and randi_range(1,1000)==1000: # randomly move up, down, left, or right, but only sometimes
		get_parent().position.y = get_parent().position.y + randi_range(-3,3)
		get_parent().position.x = get_parent().position.x + randi_range(-3,3)
	pass
