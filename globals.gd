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
	if "collectiontime" in ownedItems:
		return 10
	else:
		return 5
	return 4 #the default is 4 ive decided. you deserve to lose time for breaking my game somehow >:(

func getShopType():
	match level % 5:
		0:
			return "problems"
		1: 
			return "upgrades"
		2:
			return "problems"
		3:
			return "upgrades"
		4:
			return "mines"
		_:
			return "upgrades"
	return null

func kill():
	lives = lives - 1
	if get_tree().current_scene.name == "Game":
		get_tree().current_scene.find_child("HP").text = "%s HP" % lives
	if lives <= 0:
		print("kill")
		get_tree().change_scene_to_file("res://deathscreen.tscn")
		board = []
		nodeBoard = []

var mineCount = 0
var safeTiles = 0

var currency = 0

var shops = {
	"upgrades": [
		{
			"id": "largerstart", #implemented
			"name": "Larger starting area",
			"cost": 50,
			"description": "You're guaranteed to spawn with a 5x5 area.",
			"requirement": func():return level>=3,
			"texture": "res://textures/shop/upgrades/largerarea.png"
		},
		{
			"id": "defusal", #implemented
			"name": "Mine defusal kit",
			"cost": 15,
			"description": "Allows you to defuse one mine, every level.",
			"requirement": func():return level>=1,
			"texture": "res://textures/shop/upgrades/defusal.png"
		},
		#{
			#"id": "placeholder",
			#"name": "Secret placeholder",
			#"cost": 10,
			#"description": "Holds [color=red]place[/color].",
			#"requirement": func(): return level>=1,
			#"texture": "res://textures/shop/upgrades/placeholder.png"
		#},
		{
			"id": "collectiontime", #implemented
			"name": "More time!",
			"cost": 70,
			"description": "Doubles duration of the collection phase",
			"requirement": func(): return level>=2,
			"texture": "res://textures/shop/upgrades/collectiontime.png"
		},
		{
			"id": "payraise", #implemented
			"name": "Payraise",
			"cost": 70,
			"description": "25% more currency",
			"requirement": func(): return level>=2,
			"texture": "res://textures/shop/upgrades/payraise.png"
		},
		{
			"id": "donotbuythis", #no need to implement. i do not know why i added this but i do not feel like removing it
			"name": "billionaire",
			"cost": 1e9,
			"description": "dont even [color=red]think[/color] about buying this.",
			"requirement": func(): return level>=10,
			"texture": "res://textures/shop/upgrades/moneybag.png"
		}
	],
	"mines": [
		{
			"id": "halfmine", #implemented
			"name": "Half mine",
			"type": "passive",
			"description": "Mines can now have a value of 0.5 mines. (they're not half as deadly)",
			"requirement": func():return level>=1,
			"texture": "res://textures/shop/mines/halfmines.png"
		},
		{
			"id": "homingmine", #implemented
			"name": "Homing mine",
			"type": "active",
			"description": "[shake rate=20.0 level=5 connected=1]It is coming.[/shake]",
			"requirement": func():return level>=1,
			"texture": "res://textures/shop/mines/homingmine.png"
		}
	],
	"problems": [
		{
			"id": "flashlight",#implemented
			"name": "Flashlight",
			"description": "You can only see the area around your cursor.",
			"requirement": func():return level>=1,
			"texture": "res://textures/shop/problems/flashlight.png"
		},
		{
			"id": "movement",#implemented
			"name": "Moving tiles",
			"description": "they're alive they're alive they're alive they're alive",
			"requirement": func():return level>=1,
			"texture": "res://textures/shop/problems/movingtiles.png"
		},
		{
			"id": "morehalfmines",#implemented
			"name": "More half mines",
			"description": "Half mines are twice as common",
			"requirement": func():return "halfmine" in ownedItems,
			"texture": "res://textures/shop/problems/morehalfmines.png"
		},
		#{
		#	"id": "whereishoming",
		#	"name": "Where did it go?",
		#	"description": "im so sorry",
		#	"requirement": func():return "homingmines" in ownedItems,
		#	"texture": "res://textures/shop/problems/whereisbro.png"
		#}
		{
			"id": "evilhoming", #implemented
			"name": "Homing Mine v2.0",
			"description": "Homing Mine is much more aggressive.",
			"requirement": func():return "homingmines" in ownedItems,
			"texture": "res://textures/shop/problems/minev2.png"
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
