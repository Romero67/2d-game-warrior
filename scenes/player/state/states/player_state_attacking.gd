extends PlayerStateBase

@export var area_damage: Area2D

func start() -> void:
	player.play_animation(player.animations_names.ATTACKING+player.looking_at)
	var cant_frames = player.animated_sprite.sprite_frames.get_frame_count(player.animations_names.ATTACKING+player.looking_at)
	player.animated_sprite.sprite_frames.set_animation_loop(player.animations_names.ATTACKING+player.looking_at, false)
	
	disabled_collision()

func on_process(delta) -> void:
	verify_collision_with_enemies()

func on_input(event) -> void:
	pass

func _on_animated_sprite_2d_animation_finished() -> void:
	if Input.is_action_pressed("attack"):
		state_machine.change_to(player.states_names.ATTACKING)
	else: state_machine.change_to(player.states_names.IDLE)

func verify_collision_with_enemies():
	for body in area_damage.get_overlapping_bodies():
		if body.is_in_group("mob"):
			body.queue_free()

#Disabled colision not looking
func disabled_collision() -> void:
	var NodeName = 'Collision'+player.looking_at.capitalize()
	
	for child: CollisionPolygon2D in area_damage.get_children():
		if child.name != NodeName:
			child.disabled = true
		else: child.disabled = false
