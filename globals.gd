extends Node

var hi = true # it has been revealed
var board = []
var nodeBoard = []

var lastMouseHover
var exitCoords = []

var clickedTiles = 0 # Just for this board
var totalClickedTiles = 0

var inPhase2 = false

var level = 1
var lives = 1
func determineSize():
	return [level+4, level+4]

func getTimerDuration():
	return 5

func getShopType():
	if level % 3 == 0:
		return "mines"
	elif level % 3 == 1:
		return "upgrades"
	elif level % 3 == 2:
		return "problems"
	return null

func kill():
	lives = lives - 1
	if lives <= 0:
		print("kill")
		get_tree().change_scene_to_file("res://deathscreen.tscn")

var mineCount = 0
var safeTiles = 0

var currency = 0

var shops = {
	"upgrades": [
		{
			"id": "largerstart",
			"name": "Larger starting area",
			"cost": 50,
			"description": "You're guaranteed to spawn with a 5x5 area.",
			"requirement": func():return level>=1,
			"texture": "res://textures/shop/upgrades/largerarea.png"
		},
		{
			"id": "defusal",
			"name": "Mine defusal kit",
			"cost": 20,
			"description": "Allows you to defuse one mine, every level.",
			"requirement": func():return level>=1,
			"texture": "res://textures/shop/upgrades/defusal.png"
		},
		{
			"id": "placeholder",
			"name": "Secret placeholder",
			"cost": 10,
			"description": "Holds place.",
			"requirement": func(): return level>=1,
			"texture": "res://textures/shop/upgrades/placeholder.png"
		}
	],
	"mines": [
		{
			"id": "halfmine",
			"name": "Half mine",
			"type": "passive",
			"description": "Mines can now have a value of 0.5 mines. (they're not half as deadly)",
			"requirement": func():return level>=1,
			"texture": "res://textures/shop/mines/placeholder.png"
		}
	],
	"problems": [
		{
			"id": "flashlight",
			"name": "Flashlight",
			"description": "You can only see the area around your cursor.",
			"requirement": func():return level>=1,
			"texture": "res://textures/shop/problems/placeholder.png"
		},
		{
			"id": "movement",
			"name": "Moving tiles",
			"description": "Tiles keep moving...",
			"requirement": func():return level>=1,
			"texture": "res://textures/shop/problems/placeholder.png"
		}
	]
}

var ownedItems = []

func _ready() -> void:
	# print(getNeighbors([2,2],1))
	pass

func getNeighbors(coords:Array,distance:int):
	var neighbors = []
	for i in range(coords[0]-distance,coords[0]+distance+1):
		for j in range(coords[1]-distance,coords[1]+distance+1):
			neighbors.append([i,j])
	return neighbors

func isInbounds(coords:Array):
	return coords[0]>=0 and coords[0]<board.size() and coords[1]>=0 and coords[1]<board[0].size()

func _process(delta: float) -> void:
	pass
