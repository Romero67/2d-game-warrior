class_name Player extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var animations_names: PlayerAnimationsNames = PlayerAnimationsNames.new()
var states_names: PlayerStatesNames = PlayerStatesNames.new()
var looking_at: String = PlayerLookingAt.RIGHT
var movement_stats: PlayerMovementStats = PlayerMovementStats.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	update_looking_direction()

func play_animation(animation: String) -> void:
	animated_sprite.play(animation)

func update_looking_direction() -> void:
	if Input.is_action_pressed("move_right"):
		looking_at = PlayerLookingAt.RIGHT
	elif Input.is_action_pressed("move_left"):
		looking_at = PlayerLookingAt.LEFT
	elif Input.is_action_pressed("move_up"):
		looking_at = PlayerLookingAt.UP
	elif Input.is_action_pressed("move_down"):
		looking_at = PlayerLookingAt.DOWN
