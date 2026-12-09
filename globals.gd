extends Node

var hi = true # it has been revealed
var board = []
var nodeBoard = []

var clickedTiles = 0 # Just for this board
var totalClickedTiles = 0

var level = 1
func determineSize():
	return [level+2, level+2]

var upgrades = [
	{
		"name": "Larger starting area",
		"cost": 200,
		"description": "You're guaranteed to spawn with a 5x5 area."
	}
]
var mines = [
	{
		"name": "Half mine",
		"type": "passive",
		"description": "Mines can now have a value of 0.5 mines. (not half as deadly)"
	}
]
var problems = [
	{
		"name": "Flashlight",
		"description": "You can only see the area around your cursor."
	}
]

var ownedUpgrades = []
var ownedMines = []
var ownedProblems = []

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
