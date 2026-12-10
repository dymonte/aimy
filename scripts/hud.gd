extends CanvasLayer


signal start_game

func _ready():
	show_message("AIM")

func show_message(text):
	$Message.text=text
	$Message.show()

func show_game_over(score):
	$ScoreLabel.hide()
	$HPLabel.hide()
	show_message("GAME OVER \nscore : "+str(score))
	await get_tree().create_timer(1.0).timeout
	
	$Message.text="AIM\nscore : "+str(score)
	$Message.show()
	
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()
	$QuitButton.show()

func update_score(score):
	$ScoreLabel.text=str(score)

func update_hp(hp):
	$HPLabel.text=str(hp)

func _on_start_button_pressed():
	$StartButton.hide()
	$QuitButton.hide()
	$Message.hide()
	
	$HPLabel.show()
	$ScoreLabel.show()
	
	start_game.emit()


func _on_quit_button_pressed():
	get_tree().quit()
