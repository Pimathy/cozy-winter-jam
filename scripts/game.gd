extends Node2D

const ENEMY = preload("res://scenes/enemy.tscn")

var allEnemies = {}

func _ready():
	$GameOver.visible = false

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
			break

func victory():
	var tree = get_node("Tree")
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
	# Change music -> TO DO
