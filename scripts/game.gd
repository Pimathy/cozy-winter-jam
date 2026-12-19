extends Node2D

const ENEMY = preload("res://scenes/enemy.tscn")

var allEnemies = {}

func _physics_process(delta):
	# var answer = %AnswerZone.getText()
	var answer = "A"
	var enemyList = %ShootArea.get_overlapping_bodies()

	for enemy in enemyList:
		if enemy.has_method("die") && "A" == answer:
			shoot(enemy)
			# %AnswerZone.resetText()

func shoot(enemy):
	remove_enemy(enemy)

func appear_enemy():
	var new_enemy = ENEMY.instantiate()
	print("new enemy: ", new_enemy)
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
	print("timeout")
	appear_enemy()
