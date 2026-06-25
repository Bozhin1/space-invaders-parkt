extends Control

var bg_speed = 100 

func _process(delta):
	
	$ParallaxBackground.scroll_offset.y += bg_speed * delta


func _on_button_pressed():

	get_tree().change_scene_to_file("res://main.tscn")

func _on_exit_button_pressed():
	
	get_tree().quit()
