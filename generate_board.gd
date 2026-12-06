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
	print(board)
	print(placedMines)
	
	# Visualize board
	get_parent().find_child("Tile").set("coords", [0, 0])
	for i in range(width):
		for j in range(height):
			var clone = get_parent().find_child("Tile").duplicate()
			clone.position.x = -180+i*400/width
			clone.position.y = -180+j*400/height
			clone.set_meta("coords", [i,j])
			get_parent().add_child.call_deferred(clone)
	pass

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	generateBoard(10, 10, 0.3)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
