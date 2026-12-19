extends CharacterBody2D

@onready var player = get_parent().get_node("Tree") # replace with player node in the game 
@onready var icon = $AnimatedSprite2D

const ENEMY_SPEED = 50
var answerQuestions = {}
var text_file_path #TO DO

signal dead

func _ready():
	icon.play("default")
	answerQuestions = create_dict(text_file_path)
	set_question()

func _physics_process(_delta):	
	var direction = global_position.direction_to(player.global_position)
	
	var angle = direction.angle()
	icon.rotation = angle
	
	velocity = direction * ENEMY_SPEED
	move_and_slide()

func die():
	icon.play("failed")
	await get_tree().create_timer(0.5).timeout
	queue_free()
	dead.emit(self)
	
func get_answer():
	# return answerQuestions[$Question.text]
	pass # TO DO

func set_question():
	# $Question.text = pick_random(answerQuestions)
	pass # TO DO

func pick_random(dict: Dictionary):
	return dict.keys().pick_random()

func create_dict(file_path):
	pass # TO DO
