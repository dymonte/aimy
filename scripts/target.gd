extends RigidBody2D

@export var deathParticle:PackedScene

var points : int


var type="target"
var target_type : String ="normal"

func _ready():
	hide()

func initiate(pos:Vector2,pts:int=10,col:Color=Color("#5CF4A9"),t:String="normal",s:float=1):
	position=pos
	modulate=col
	points=pts
	get_tree().current_scene.targets.append(self)
	
	target_type=t

	$Sprite2D.scale*=s
	$CollisionShape2D.scale*=s
	show()



func kill():
	var _particle=deathParticle.instantiate()
	_particle.position=global_position
	_particle.emitting=true

	_particle.self_modulate=modulate
	
	get_tree().current_scene.add_child(_particle)
	
	match target_type:
			
		"fake":
			get_tree().current_scene.clear_targets()
			get_tree().current_scene.spawn_random_target()
			get_tree().current_scene.add_hp(-1)
			
		"real":
			
			get_tree().current_scene.clear_targets()
			get_tree().current_scene.spawn_random_target()
			
		"trap":
			if randi_range(1,2)==1:
				for i in [-20,20]:
					var target1=get_tree().current_scene.target_scene.instantiate()
					get_tree().current_scene.add_child(target1)
					target1.initiate(position-Vector2(i,0),5,Color("#EA638C"),"sub_target",0.5)
				
			else:
				for i in [-20,20]:
					var target1=get_tree().current_scene.target_scene.instantiate()
					get_tree().current_scene.add_child(target1)
					target1.initiate(position-Vector2(0,i),5,Color("#EA638C"),"sub_target",0.5)
			
		"sub_target":
			if get_tree().current_scene.targets==[]:
				get_tree().current_scene.spawn_random_target()

		_:
			get_tree().current_scene.spawn_random_target()
	
	queue_free()
