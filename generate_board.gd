extends MeshInstance2D


func generateBoard(width, height, mine_ratio) -> void:
	# Generates 2x2 empty board
	var board = []
	board.resize(height)
	var row = []
	row.resize(width)
	for i in range(height):
		board[i]=row.duplicate_deep(2)
	
	# Place mines
	var placedMines = 0
	while placedMines < width*height*mine_ratio:
		var randCoords = [randi_range(0,width-1), randi_range(0,height-1)]
		if board[randCoords[0]][randCoords[1]]!='X':
			board[randCoords[0]][randCoords[1]] = 'X'
			placedMines = placedMines + 1
	
	# Place numbers
	for x in range(width):
		for y in range(height):
			if board[x][y]!="X":
				var borderingMines = 0
				for n in range(9):
					var offsetCoords = [x+n%3-1, y+floor(n/3)-1] # Check everything in 3x3 square around
					if offsetCoords[0] > 0 and offsetCoords[0] < width and offsetCoords[1] > 0 and offsetCoords[1] < height:
						if str(board[offsetCoords[0]][offsetCoords[1]])=='X':
							borderingMines = borderingMines + 1
				if borderingMines != 0:
					board[x][y] = borderingMines
				
	print(board)
	print(placedMines)
	Globals.board = board
	
	# Visualize board
	for x in range(width):
		for y in range(height):
			var clone = get_parent().find_child("Tile").duplicate()
			clone.position.x = -180+x*400/width
			clone.position.y = -180+y*400/height
			clone.name = "Tile " + str(x) + " " + str(y)
			get_parent().add_child.call_deferred(clone)
			
	get_parent().find_child("Tile").queue_free()
	pass

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	generateBoard(10, 10, 0.18)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
