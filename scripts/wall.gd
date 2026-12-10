extends RigidBody2D
var type="wall"

# Called when the node enters the scene tree for the first time.
func _ready():
	scale*=10
	
	$ColorRect.scale*=10
	#$Wall.get_node('CollisonShape2D').scale*=10
	$ColorRect.modulate=Color(1,0,1)
	$CollisionShape2D.scale*=10


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_body_entered(body):
	if body is Area2D:print('ds')
