extends CharacterBody2D

@onready var animator: AnimatedSprite2D = $AnimatedSprite2D
@onready var nav_agent: NavigationAgent2D = $NavigationAgent2D

var movementEnabled = true

func _on_enemie_defeated() -> void:
	movementEnabled = false
	animator.play("slime_death")
	pass # Replace with function body.


func _on_enemie_hurt(ammount: Variant) -> void:
	movementEnabled = false
	animator.play("slime_hurt")
	pass # Replace with function body.


func _on_animation_finished() -> void:
	if (animator.animation.contains("hurt")):
		movementEnabled = true
	if(animator.animation.contains("death")):
		queue_free()

# MARK: Pathfinding section!

var speed = 30

func _ready():
	nav_agent.path_desired_distance = 4.0
	nav_agent.target_desired_distance = 4.0
	call_deferred("actor_setup")

func actor_setup():
	# Wait for the first physics frame so the NavigationServer can sync.
	await get_tree().physics_frame


func _physics_process(delta):
	if !movementEnabled:
		return
	if nav_agent.is_navigation_finished():
		# TODO: when the tracking is done, maybe try attacks later?
		animator.play("fox_run")
		return

	var current_agent_position: Vector2 = global_position
	var next_path_position: Vector2 = nav_agent.get_next_path_position()
	# FIXME: not really working right now, but idk..
	if next_path_position.y > 0 and !(next_path_position.x > 0 or next_path_position.x < 0): # move up
		animator.play("fox_run")
	elif next_path_position.y < 0 and !(next_path_position.x > 0 or next_path_position.x < 0): # move down
		animator.play("fox_run")
	if  next_path_position.x > 0: # right
		animator.play("fox_run")
	elif next_path_position.x < 0: # left
		animator.play("fox_run")
		
	velocity = current_agent_position.direction_to(next_path_position) * speed
	move_and_slide()




func was_player_spotted(boola: bool, body: Node2D) -> void:
	if boola:
		nav_agent.target_position = body.global_position
	else:
		nav_agent.target_position = nav_agent.target_position
