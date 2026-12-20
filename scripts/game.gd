extends Node2D

const ENEMY = preload("res://scenes/enemy.tscn")

var allEnemies = {}
var nbAnswers = 0

func _ready():
	await get_tree().process_frame
	
	$AudioStreamPlayer2D.play()
	$GameOver.visible = false
	$Victory.visible = false
	
	$AnswerZone.grab_focus()
	
	# Make buttons get big when mouse enters and get back to normal size when mouse leaves
	var buttons = $GameOver/VBoxContainer/Buttons.get_children() + $Victory/VBoxContainer/Buttons.get_children()
	for btn in buttons:
		btn.pivot_offset = btn.size / 2.0
		btn.mouse_entered.connect(_on_button_mouse_entered.bind(btn))
		btn.mouse_exited.connect(_on_button_mouse_exited.bind(btn))

func _physics_process(_delta):
	var answer = %AnswerZone.get_text()
	var enemyList = %ShootArea.get_overlapping_bodies()

	for enemy in enemyList:
		# if the ennemi is a star (have the function die = only star)
		# and if the answer of the question is correct one 
		if enemy.has_method("die_success") &&  answer.to_lower() == enemy.get_answer():
			enemy.die_success()
			$Tree.next_phase()
			%AnswerZone.text = ""
			nbAnswers += 1
			break
	
	if nbAnswers >= 5 && $Tree.hp > 0 :
		victory()

func victory():
	get_tree().paused = true
	var tree = get_node("Tree")
	tree.get_node("HealthBar").visible = false
	tree.get_parent().remove_child(tree)
	get_node("Victory").add_child(tree)
	$Victory.visible = true
	$Victory/AudioStreamPlayer2D.play()

func appear_enemy():
	var new_enemy = ENEMY.instantiate()
	new_enemy.connect("dead", _on_enemy_death)
	
	%SpawnPath.progress_ratio=randf()
	new_enemy.global_position = %SpawnPath.global_position
	add_child(new_enemy)
	
	var key = str(allEnemies.size())
	allEnemies[key] = new_enemy
	
func _on_enemy_death(enemy):
	remove_enemy(enemy)
	enemy.queue_free()

func remove_enemy(enemy):
	for i in allEnemies.keys():
		if allEnemies[i] == enemy:
			allEnemies.erase(enemy)
	
func _on_timer_timeout() -> void:
	appear_enemy()

func _on_tree_tree_death() -> void:
	# quand signal tree_death affichage game over (perd tous les pv)
	$GameOver.visible = true
	get_tree().paused = true
	$GameOver/AudioStreamPlayer2D.play()

func reset_game():
	# Remove all enemies
	if allEnemies.size() > 0:
		for i in allEnemies.keys():
			if is_instance_valid(allEnemies[i]) and allEnemies[i].has_method("die_success"):
				allEnemies[i].die_success()
	# Hide screens
	$GameOver.visible = false
	$Victory.visible = false
	
	# Reset number of answers given
	nbAnswers = 0
	
	# Reset all music
	AudioManager.music_player.stop()
	$AudioStreamPlayer2D.stop()
	$GameOver/AudioStreamPlayer2D.stop()
	$Victory/AudioStreamPlayer2D.stop()
	# Start the game music again
	$AudioStreamPlayer2D.play(0.0)

func _on_restart_button_pressed() -> void:
	reset_game()
	if $Tree:
		$Tree.reset_life()
	else:
		var tree = get_node("Victory").get_node("Tree")
		tree.get_parent().remove_child(tree)
		get_node("Victory").get_parent().add_child(tree)
		tree.reset_life()
		tree.get_node("HealthBar").visible = true
		
	get_tree().paused = false

func _on_home_page_button_pressed() -> void:
	get_tree().paused = false
	$GameOver/AudioStreamPlayer2D.stop()
	SceneManager.on_menu_pressed()

func _on_button_mouse_entered(sender: Button) -> void:
	sender.scale = Vector2(1.1, 1.1)

func _on_button_mouse_exited(sender: Button) -> void:
	sender.scale = Vector2(1.0, 1.0)
