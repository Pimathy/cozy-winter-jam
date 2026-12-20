extends Node2D

const ENEMY = preload("res://scenes/enemy.tscn")

var allEnemies = {}
var nbAnswers = 0

func _ready():
	await get_tree().process_frame
	
	$GameOver.visible = false
	$Victory.visible = false
	
	for btn in $GameOver/VBoxContainer/Buttons.get_children():
		btn.pivot_offset = btn.size / 2.0
		btn.mouse_entered.connect(_on_button_mouse_entered.bind(btn))
		btn.mouse_exited.connect(_on_button_mouse_exited.bind(btn))

func _physics_process(_delta):
	var answer = %AnswerZone.get_text()
	var enemyList = %ShootArea.get_overlapping_bodies()

	for enemy in enemyList:
		# if the ennemi is a star (have the function die = only star)
		# and if the answer of the question is correct one 
		if enemy.has_method("die_success") &&  answer == enemy.get_answer():
			enemy.die_success()
			$Tree.next_phase()
			%AnswerZone.text = ""
			nbAnswers += 1
			break
	
	if nbAnswers == 5 && $Tree.hp > 0 :
		victory()

func victory():
	get_tree().paused = true
	var tree = get_node("Tree")
	tree.get_node("HealthBar").visible = false
	tree.get_parent().remove_child(tree)
	get_node("Victory").add_child(tree)
	$Victory.visible = true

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
	# Change music -> TO DO

func reset_game():
	if allEnemies.size() > 0:
		for i in allEnemies.keys():
			if is_instance_valid(allEnemies[i]) and allEnemies[i].has_method("die_success"):
				allEnemies[i].die_success()
	
	$GameOver.visible = false
	nbAnswers = 0

func _on_restart_button_pressed() -> void:
	reset_game()
	$Tree.reset_life()
	get_tree().paused = false

func _on_home_page_button_pressed() -> void:
	get_tree().paused = false
	SceneManager.on_menu_pressed()


func _on_button_mouse_entered(sender: Button) -> void:
	sender.scale = Vector2(1.1, 1.1)

func _on_button_mouse_exited(sender: Button) -> void:
	sender.scale = Vector2(1.0, 1.0)
