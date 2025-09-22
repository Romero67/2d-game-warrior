extends PlayerStateBase

func start() -> void:
	player.play_animation(player.animations_names.IDLE+player.looking_at)

func on_process(delta) -> void:
	player.play_animation(player.animations_names.IDLE+player.looking_at)
	
	if (
		Input.is_action_pressed("move_up") ||
		Input.is_action_pressed("move_down") ||
		Input.is_action_pressed("move_left") ||
		Input.is_action_pressed("move_right") 
	):
		state_machine.change_to(player.states_names.WALKING)

func on_input(event) -> void:
	if (
		InputMap.event_is_action(event, "move_up") ||
		InputMap.event_is_action(event, "move_down") ||
		InputMap.event_is_action(event, "move_left") ||
		InputMap.event_is_action(event, "move_right") 
	):
		state_machine.change_to(player.states_names.WALKING)
	
	if InputMap.event_is_action(event, "attack"):
		state_machine.change_to(player.states_names.ATTACKING)
