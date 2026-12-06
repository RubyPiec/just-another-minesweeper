extends Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var coords = [0,0]
	pass # Replace with function body.

func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		print("yoo im clicked")
		print(self.get_meta("coords"))
		get_parent().texture = load("res://textures/clicked tile empty.png")
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
