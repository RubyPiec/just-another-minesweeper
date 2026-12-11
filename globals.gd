extends Node

var hi = true # it has been revealed
var board = []
var nodeBoard = []

var clickedTiles = 0 # Just for this board
var totalClickedTiles = 0

var level = 1
func determineSize():
	return [level+4, level+4]

func getShopType():
	if level % 3 == 0:
		return "mines"
	elif level % 3 == 1:
		return "upgrades"
	elif level % 3 == 2:
		return "problems"
	return null

var mineCount = 0
var safeTiles = 0

var currency = 0

var shops = {
	"upgrades": [
		{
			"id": "largerstart",
			"name": "Larger starting area",
			"cost": 200,
			"description": "You're guaranteed to spawn with a 5x5 area.",
			"requirement": func():return mineCount>=1
		},
		{
			"id": "placeholder",
			"name": "Secret upgrade??",
			"cost": 2,
			"description": "wowie, this should only be purchasable past level 1.",
			"requirement": func():return level>=2
		},
		{
			"id": "placeholder2",
			"name": "second placeholder",
			"cost": 3,
			"description": "hi this is the second placeholder made to fill up the list.,..",
			"requirement": func():return true
		},
		{
			"id": "placeholder3",
			"name": "THIRD placeholder",
			"cost": 4,
			"description": "hi this is the THIRD placeholder made to fill up the list.,..",
			"requirement": func():return false
		},
		{
			"id": "placeholder4",
			"name": "last placeholder..",
			"cost": 4,
			"description": "hi this is the LAST placeholder made to fill up the list.,..",
			"requirement": func():return false
		}
	],
	"mines": [
		{
			"id": "halfmine",
			"name": "Half mine",
			"type": "passive",
			"description": "Mines can now have a value of 0.5 mines. (not half as deadly)"
		}
	],
	"problems": [
		{
			"id": "flashlight",
			"name": "Flashlight",
			"description": "You can only see the area around your cursor."
		}
	]
}

var ownedItems = []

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
