extends Node2D

var enemy_scene = preload("res://enemy.tscn")
var asteroid_scene = preload("res://asteroid.tscn")
var zigzag_scene = preload("res://zigzag_enemy.tscn") 
var rng = RandomNumberGenerator.new()
var score_textures = [
	preload("res://PNG/UI/numeral0.png"),
	preload("res://PNG/UI/numeral1.png"), 
	preload("res://PNG/UI/numeral2.png"),
	preload("res://PNG/UI/numeral3.png"),
	preload("res://PNG/UI/numeral4.png"),
	preload("res://PNG/UI/numeral5.png"),
	preload("res://PNG/UI/numeral6.png"),
	preload("res://PNG/UI/numeral7.png"),
	preload("res://PNG/UI/numeral8.png"),
	preload("res://PNG/UI/numeral9.png"),
]

var score = 0
var lives = 3
var bg_speed = 150 



func _process(delta):
	
	$ParallaxBackground.scroll_offset.y += bg_speed * delta

func _on_timer_timeout(): 
	var random_chance = randf() 
	var object_to_spawn 
	

	if score < 50:
		object_to_spawn = enemy_scene.instantiate()
		

	elif score < 150:
		if random_chance < 0.2:
			object_to_spawn = asteroid_scene.instantiate()
		else:
			object_to_spawn = enemy_scene.instantiate()
			
	
	else:
		if random_chance < 0.2:
			object_to_spawn = asteroid_scene.instantiate()
		elif random_chance < 0.5:
			object_to_spawn = zigzag_scene.instantiate()
		else:
			object_to_spawn = enemy_scene.instantiate()

	
	var screen_width = get_viewport_rect().size.x
	var random_x = randf_range(30, screen_width - 30)
	
	object_to_spawn.position = Vector2(random_x, -50)
	add_child(object_to_spawn)


func add_score():
	score += 10
	
	
	var thousands = (score / 1000) % 10
	var hundreds = (score / 100) % 10
	var tens = (score / 10) % 10
	var ones = (score / 1) % 10
	
	
	$ScoreUI/Digit0.texture = score_textures[thousands]
	$ScoreUI/Digit1.texture = score_textures[hundreds]
	$ScoreUI/Digit2.texture = score_textures[tens]
	$ScoreUI/Digit3.texture = score_textures[ones]

		
func lose_life():
	lives -= 1
	if lives == 2:
		$LivesUI/DigitIcon.texture = preload("res://PNG/UI/numeral2.png")
	elif lives == 1:
		$LivesUI/DigitIcon.texture = preload("res://PNG/UI/numeral1.png")
	elif lives <= 0:
		$LivesUI.hide() 
		game_over()

func game_over():
	$Timer.stop()
	

	$GameOverScreen.show()
	if has_node("Player"):
		$Player.queue_free()

func _on_button_pressed():
	get_tree().reload_current_scene()
