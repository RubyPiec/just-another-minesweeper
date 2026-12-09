extends Node

var hi = true # it has been revealed
var board = []
var nodeBoard = []
var clickedTiles = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# print(getNeighbors([2,2],1))
	pass # Replace with function body.

func getNeighbors(coords:Array,distance:int):
	var neighbors = []
	for i in range(coords[0]-distance,coords[0]+distance+1):
		for j in range(coords[1]-distance,coords[1]+distance+1):
			neighbors.append([i,j])
	return neighbors

func isInbounds(coords:Array):
	return coords[0]>=0 and coords[0]<board.size() and coords[1]>=0 and coords[1]<board[0].size()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
