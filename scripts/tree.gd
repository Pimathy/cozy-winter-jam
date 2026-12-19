extends CharacterBody2D

const MAX_HP = 5
var hp = MAX_HP

signal tree_death

func _ready():
	pass # TO DO HEALTH
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("die"):
		hp -= 1
		
		if hp <= 0 :
			tree_death.emit()
		
		body.die()
