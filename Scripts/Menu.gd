extends Node2D


func _on_Start_Button_button_down():
	if get_tree().change_scene_to_file("res://Scenes/Game.tscn") != OK:
		print("Error changing scene to Game")

func _on_TextureButton_pressed():
	$TextureButton/AudioStreamPlayer.play()
