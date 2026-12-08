extends Node

var hi = true # it has been revealed
var board = []
var nodeBoard = []
var clickedTiles = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# print(getNeighbors([2,2],1))
	pass # Replace with function body.

func getNeighbors(coords:Array,range:int):
	var neighbors = []
	for i in range(coords[0]-range,coords[0]+range+1):
		for j in range(coords[1]-range,coords[1]+range+1):
			neighbors.append([i,j])
	return neighbors

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
