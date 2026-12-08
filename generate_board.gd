extends MeshInstance2D

func generateBoard(width, height, mine_ratio, coords, range) -> void:
	# Generates 2D empty board that frees up a (2n+1)x(2n+1) area around a coordinate
	var board = []
	board.resize(height)
	var row = []
	row.resize(width)
	for i in range(height):
		board[i]=row.duplicate_deep(2) # Makes each row individually editable
	
	# Place mines
	# Avoid mines around the coordinates
	var trueRange = 2*range-1
	var safeSpots = []
	for n in range(trueRange**2):
		safeSpots.append([coords[0]+n%trueRange-range, coords[1]+floor(n/trueRange)-range])
	print(safeSpots)
	print([2,1] in safeSpots)
	var placedMines = 0
	while placedMines < width*height*mine_ratio:
		var randCoords = [randi_range(0,height-1), randi_range(0,width-1)]
		if board[randCoords[0]][randCoords[1]]!='X':
			if [randCoords[0], randCoords[1]] not in safeSpots:
				board[randCoords[0]][randCoords[1]] = 'X'
				placedMines = placedMines + 1
	
	# Place numbers
	for x in range(width):
		for y in range(height):
			if str(board[y][x])!="X":
				var borderingMines = 0
				for n in range(9):
					var offsetCoords = [x+n%3-1, y+floor(n/3)-1] # Check everything in 3x3 square around
					if offsetCoords[0] >= 0 and offsetCoords[0] < width and offsetCoords[1] >= 0 and offsetCoords[1] < height:
						if str(board[offsetCoords[1]][offsetCoords[0]])=='X':
							borderingMines = borderingMines + 1
				if borderingMines != 0:
					board[y][x] = borderingMines
				
	print(board)
	print(placedMines)
	Globals.board = board
	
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
			clone.position.x = -180+x*400/width
			clone.position.y = -180+y*400/height
			clone.name = "Tile " + str(x) + " " + str(y) # They're swapped for some reason.
			get_parent().add_child.call_deferred(clone)
		Globals.nodeBoard.append(row)
	# print(Globals.nodeBoard)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visualizeBoard(10,10)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
