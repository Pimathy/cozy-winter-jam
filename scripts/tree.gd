extends CharacterBody2D

@onready var icon = $AnimatedSprite2D

const MAX_HP = 5
var hp = MAX_HP

signal tree_death

func _ready():
	reset_life()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("die_fail"):
		hp -= 1
		
		$HealthBar.value = hp
		$HealthBar/Label.text = str(hp)+"/"+str(MAX_HP)
		
		if hp <= 0 :
			tree_death.emit()
		
		get_parent().nbAnswers += 1
		body.die_fail()
		
func next_phase():
	match icon.animation:
		&"state0":
			icon.play("state1")
		&"state1":
			icon.play("state2")
		&"state2":
			icon.play("state3")
		&"state3":
			icon.play("state4")
			get_parent().nbAnswers += 1
		_:
			pass

func reset_life():
	icon.play("state0")
	hp = MAX_HP
	$HealthBar.max_value = MAX_HP
	$HealthBar.value = hp
	$HealthBar/Label.text = str(hp)+"/"+str(MAX_HP)
