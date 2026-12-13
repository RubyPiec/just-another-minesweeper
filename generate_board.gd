extends MeshInstance2D

func generateBoard(width, height, mine_ratio, coords, distance) -> void:
	# Generates 2D empty board that frees up a (2n+1)x(2n+1) area around a coordinate
	var board = []
	board.resize(height)
	var row = []
	row.resize(width)
	for i in range(height):
		board[i]=row.duplicate_deep(2) # Makes each row individually editable
	
	Globals.exitCoords = []
	
	# Place mines
	# Avoid mines around the coordinates
	var mines = ['x', 'X']
	
	var safeSpots = Globals.getNeighbors(coords, distance)
	var placedMines = 0.0
	var placementAttempts = 0
	
	while placedMines < width*height*mine_ratio:
		if placementAttempts > width*height*10: 
			# for a 300x300 board this still only takes like 900k attempts. shouldn't run for too long?
			# i know this can definitely be optimized by only randomizing over the non-visited squares
			print("Unable to place all mines.")
			break
		placementAttempts = placementAttempts + 1
		var randCoords = [randi_range(0,height-1), randi_range(0,width-1)]
		if board[randCoords[0]][randCoords[1]] not in mines:
			if [randCoords[0], randCoords[1]] not in safeSpots:
				if placedMines+1 <= ceil(width*height*mine_ratio):
					if "halfmine" in Globals.ownedItems:
						if (randi_range(1,5)>4) or ("morehalfmines" in Globals.ownedItems and randi_range(1,5)<2):
							print("HALFMINE PLACED")
							board[randCoords[0]][randCoords[1]] = 'x'
							placedMines = placedMines + 0.5
						else:  #this code is a mess im so sorry
							board[randCoords[0]][randCoords[1]] = 'X'
							placedMines = placedMines + 1.0
					else:
						board[randCoords[0]][randCoords[1]] = 'X'
						placedMines = placedMines + 1.0
				elif placedMines+0.5 <= ceil(width*height*mine_ratio):
					if "halfmine" in Globals.ownedItems:
						board[randCoords[0]][randCoords[1]] = 'x'
						placedMines = placedMines + 0.5
	Globals.mineCount = placedMines
	
	# Place numbers
	var safeTiles = 0
	for x in range(width):
		for y in range(height):
			if str(board[y][x]) not in mines:
				safeTiles = safeTiles+1
				var borderingMines = 0.0
				var neighbors = Globals.getNeighbors([x,y], 1)
				for offsetCoords in neighbors:
					if offsetCoords[0] >= 0 and offsetCoords[0] < width and offsetCoords[1] >= 0 and offsetCoords[1] < height:
						if str(board[offsetCoords[1]][offsetCoords[0]])=='X':
							borderingMines = borderingMines + 1.0
						if str(board[offsetCoords[1]][offsetCoords[0]])=='x':
							borderingMines = borderingMines + 0.5
				if borderingMines != 0:
					board[y][x] = borderingMines
				else:
					# Generates possible exit coordinates
					Globals.exitCoords.append([y,x])
				
	Globals.safeTiles = safeTiles
	print(board)
	# print(placedMines)
	Globals.board = board
	get_parent().find_child("MineCount").text='Level [color="#00ee00"]%s[/color]\n[color="#ff3333"]%s[/color] mines' % [Globals.level, int(placedMines) if fmod(placedMines,1.0) == 0 else placedMines]
	pass

func visualizeBoard(width, height):
	# KILLS the previous board
	Globals.nodeBoard = []
	for tile in get_parent().get_children():
		if tile.name.match("*Tile *"):
			tile.name = "garbage" # Frees up the name
			tile.queue_free()
		
	for x in range(width):
		var row = []
		for y in range(height):
			var clone = get_parent().find_child("Tile").duplicate()
			row.append(clone)
			clone.scale.x = 400.0/float(width)/16.0
			clone.scale.y = 400.0/float(height)/16.0
			clone.position.x = -200+200/width+x*400/width
			clone.position.y = -200+200/height+y*400/height
			clone.name = "Tile " + str(x) + " " + str(y) # They're swapped for some reason.
			get_parent().add_child.call_deferred(clone)
		Globals.nodeBoard.append(row)
	# print(Globals.nodeBoard)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visualizeBoard(Globals.determineSize()[0],Globals.determineSize()[1])
	
	# Generate UI elements
	get_parent().find_child("CurrencyText").text = str(int(Globals.currency))
	get_parent().find_child("MineCount").text='Level [color="#00ee00"]%s[/color]\n ' % [Globals.level]
	get_parent().find_child("HP").text = "%s HP" % Globals.lives
	
	if "homingmine" in Globals.ownedItems:
		var homingminescene = preload("res://homingmine.tscn")
		var homingmine = homingminescene.instantiate()
		get_parent().add_child.call_deferred(homingmine)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
