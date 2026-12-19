extends CharacterBody2D

@onready var player = null # replace with player node in the game 
@onready var icon = $Icon

const ENEMY_SPEED = 50

func _physics_process(delta):	
	var direction = global_position.direction_to(player.global_position)
	
	var angle = direction.angle()
	icon.rotation = angle
	
	velocity = direction * ENEMY_SPEED
	move_and_slide()
