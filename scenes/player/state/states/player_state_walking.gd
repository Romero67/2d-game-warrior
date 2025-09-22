extends PlayerStateBase

func start() -> void:
	player.play_animation(player.animations_names.WALKING+player.looking_at)

func on_process(delta) -> void:
	player.play_animation(player.animations_names.WALKING+player.looking_at)
	
	if (
		!Input.is_action_pressed("move_up") &&
		!Input.is_action_pressed("move_down") &&
		!Input.is_action_pressed("move_left") &&
		!Input.is_action_pressed("move_right") 
	):
		state_machine.change_to(player.states_names.IDLE)
	
	var velocity = Vector2.ZERO
	
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * player.movement_stats.SPEED_WALK
	
	player.velocity = velocity
	player.move_and_slide()

func on_input(event) -> void:
	if InputMap.event_is_action(event, "attack"):
		state_machine.change_to(player.states_names.ATTACKING)
