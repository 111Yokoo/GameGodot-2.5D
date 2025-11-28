extends Node2D

func spawn_enemy():
	var new_enemy = preload("res://scenes/enemy.tscn").instantiate()
	%PathFollow2D.progress_ratio = randf()
	new_enemy.global_position = %PathFollow2D.global_position
	add_child(new_enemy)
	

func _on_timer_timeout() -> void:
	spawn_enemy()

func _on_player_health_depleted() -> void:
	%GameOver.visible = true
	get_tree().paused = true

var time_elapsed = 0.0
func _process(delta: float) -> void:
	time_elapsed += delta
	var display_time = int(time_elapsed * 100) / 100.0
	%TimeGame.text = "Time: " + str(display_time)

func _on_button_over_pressed() -> void:
		%GameOver.visible = false
		get_tree().paused = false
		get_tree().reload_current_scene()
