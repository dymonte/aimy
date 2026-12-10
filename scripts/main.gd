extends Node
@export var target_scene: PackedScene
var score=0

var playing=false

var hp=0

var targets=[]

var stop=false #1 2 3 soleil
var stop_co



# Called when the node enters the scene tree for the first time.
func _ready():
	
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	
	
	$HUD.get_node("ScoreLabel").hide()
	
	

func start_game():
	spawn_random_target()
	
	score=0
	$HUD.update_score(score)
	
	hp=6
	$HUD.update_hp(hp)
	
	playing=true
	
	$StopCooldown.wait_time=randi_range(5,15)
	$StopCooldown.start()

func _process(delta):
	if Input.is_action_just_pressed("Escape"):
		if playing:
			game_over()
		else:
			get_tree().quit()
	if playing:
		if stop and ($player.position!=stop_co):
			add_hp(-1)
			$Stop.stop()
			$Stop.emit_signal("timeout")

func game_over():
	$HUD.show_game_over(score)
	playing=false
	clear_targets()
	$StopCooldown.stop()
	$Stop.stop()
	$StopWait.stop()
	$Background.color=Color("#000010")


func clear_targets():
	for t in targets:
		t.queue_free()
	targets=[]

func spawn_wall():pass


func add_score(n):
	score+=n
	$HUD.update_score(score)

func add_hp(n):
	$HitSound.play()
	hp+=n
	$HUD.update_hp(hp)
	
	if hp<=0:
		game_over()
		

func spawn_random_target():
	var target=target_scene.instantiate()
	add_child(target)

	var target_size=target.get_node("CollisionShape2D").shape.get_radius()
	
	
	var random_x1=randi_range(target_size*3, get_viewport().size.x-target_size*3)
	var random_y1=randi_range(target_size*3, get_viewport().size.y-target_size*3)
	
	var target_pos1= Vector2(random_x1,random_y1)
	
	
	match randi_range(1,10):
		1,2: #petites cibles
			target.initiate(target_pos1,20,Color("#F90093"),"tiny",0.5)
		
		3,4: #grandes cibles
			target.initiate(target_pos1,5,Color("#FED766"),"big",1.5)
		
		5: #pieges
			target.initiate(target_pos1,0,Color("#85D6C3"),"trap",1.5)
		
		6: #fake
			target.initiate(target_pos1,40,Color("#000017"),"real",1)
			var random_x2
			var random_y2
			while true:
				random_x2=randi_range(target_size*3, get_viewport().size.x-target_size*3)
				random_y2=randi_range(target_size*3, get_viewport().size.y-target_size*3)
				if abs(random_x1-random_x2)>16 or abs(random_y1-random_y2)>16:
					break
			var target_pos2= Vector2(random_x2,random_y2)
			var target2=target_scene.instantiate()
			add_child(target2)
			target2.initiate(target_pos2,0,Color("#D2F4A9"),"fake",1)
			
		_:
			target.initiate(target_pos1)

	
func _on_player_hit(hitting):
	if playing:
		if hitting: #hitting contient une target ou alors false
			add_score(hitting.points)#update affichage et score
			
			if hitting.points==20:
				$CriticalSound.play()
			else:
				$NormalSound.play()
			targets.erase(hitting)
			hitting.kill() #spawn de nouvelle target gérée par l'ancienne target
		else:
			add_hp(-1)
			



func _on_stop_wait_timeout():
	$HUD.get_node("StopMessage").text="stop!"
	stop=true
	$StopSound.play()
	$Background.color=Color("#3C0000") #660000
	$Stop.start()
	stop_co=$player.position


func _on_stop_timeout():
	$HUD.get_node("StopMessage").hide()
	stop=false
	$Background.color=Color("#000010")
	$StopCooldown.wait_time=randi_range(5,15)
	$StopCooldown.start()


func _on_stop_cooldown_timeout():
	$HUD.get_node("StopMessage").text="warning"
	$HUD.get_node("StopMessage").show()
	$Background.color=Color("#744200")
	$StopWait.start()
