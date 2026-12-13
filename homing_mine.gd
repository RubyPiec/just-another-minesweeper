extends Sprite2D

var destination
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.position.x = randi_range(0,1)*get_viewport().get_visible_rect().size[0]*2-get_viewport().get_visible_rect().size[0]
	self.position.y = randi_range(0,1)*get_viewport().get_visible_rect().size[1]*2-get_viewport().get_visible_rect().size[1]
	# print(get_viewport().get_visible_rect().size)
	pass # Replace with function body.


func _input(event):
	# Mouse in viewport coordinates.
	if event is InputEventMouseMotion:
		# print("Mouse Motion at: ", event.position-get_viewport().get_visible_rect().size/2)
		destination = event.position-get_viewport().get_visible_rect().size/2

func _process(_delta):
	if destination:
		var distances = abs(destination-self.position)
		var avgdistance = (distances[0]+distances[1])/2
		if distances[0]<100 and distances[1]<100 and "evilhoming" in Globals.ownedItems:
			self.position.x = self.position.x+(destination.x-self.position.x)/(avgdistance/2)
			self.position.y = self.position.y+(destination.y-self.position.y)/(avgdistance/2)
		else:
			self.position.x = self.position.x+(destination.x-self.position.x)/50
			self.position.y = self.position.y+(destination.y-self.position.y)/50


func _on_area_2d_mouse_entered() -> void:
	Globals.kill()
	pass # Replace with function body.
