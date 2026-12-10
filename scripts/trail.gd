extends Line2D

var queue : Array
@export var MAX_LENGTH:int

func _process(delta):
	var pos=get_tree().current_scene.get_node("player").position
	
	queue.push_front(pos)
	
	if queue.size()>MAX_LENGTH:
		queue.pop_back()
	clear_points()
	
	for point in queue:
		add_point(point)
