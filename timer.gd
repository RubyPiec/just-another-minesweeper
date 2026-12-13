extends Timer


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	get_parent().find_child("TimerText").text = 'Map will explode in [color="#ff3333"]%f[/color]' % time_left


func _on_timeout() -> void:
	Globals.lives = 1 # just making sure the player definitely does in fact die
	Globals.kill() 
	
	pass
