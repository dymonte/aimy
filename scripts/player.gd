extends Area2D


signal hit(hitting)

var inside


var color_time=0.0


func _ready():
	inside=false
	
	 # Replace with function body.



func _process(delta):
	position=get_global_mouse_position()
	if Input.is_action_just_pressed("Click"):
		hit.emit(inside)
		if inside is RigidBody2D && inside.type=="target":
			#print("points"+str(inside.points))
			
			
			inside=false
		
		modulate=Color("#EEC643")
		color_time=0.07
		
		#ajout test target
	elif color_time<=0:
		modulate=Color(1,1,1)
	else:
		color_time-=delta
		

func _on_body_exited(body):
	if body is RigidBody2D && body.type=="target":
		inside=false


func _on_body_entered(body):
	if body is RigidBody2D && body.type=="target":
		inside=body
