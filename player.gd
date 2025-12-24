extends CharacterBody2D
@export var player_hearts_container: GridContainer

@onready var anim: AnimatedSprite2D = $Node2D/AnimatedSprite2D
@onready var weapon_left: CollisionShape2D = $Area2D/weapon_left
@onready var weapon_right: CollisionShape2D = $Area2D2/weapon_right

@export var max_health: int = 8

var current_health: int = max_health

const SPEED = 300.0

var animation: String = "idle"
var anim_direction: String = "right"

var attack_timer: float = 0.0

func _ready() -> void:
	weapon_left.disabled = true
	weapon_right.disabled = true
	update_health_display()


func _physics_process(delta: float) -> void:
	if animation == "attack":
		if attack_timer < 0.1:
			attack_timer += delta
			return
		attack_timer = 0.0
		animation = "idle"
		weapon_left.disabled = true
		weapon_right.disabled = true
		return
		
	var input_direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")


	# if we have an input direction
	if input_direction:
		animation = "move"
		# tell the player to move in that direction
		velocity.x = input_direction.x * SPEED
		velocity.y = input_direction.y * SPEED
	else:
		animation = "idle"
		# if we do not have an input direction
		# tell the player to reduce their velocity until they have come to a stop
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)

	# move the player by its velocity
	move_and_slide()
	
	# if the player is moving left
	if velocity.x < 0:
		# if the player is not facing left, then make the player face left
		if anim_direction == "right":
			anim_direction = "left"
	# else if the player is moving right
	elif velocity.x > 0:
		# if the player is not facing right, then make the player face right
		if anim_direction == "left":
			anim_direction = "right"
	
	# is the player attacking
	if Input.is_action_just_pressed("attack"):
		animation = "attack"
		if anim_direction == "left":
			weapon_left.disabled = false
		else:
			weapon_right.disabled = false
	
	# update animation to reflect the state of the player
	var desired_animation_name: String = "%s_%s" % [animation, anim_direction]
	if anim.animation != desired_animation_name:
		if anim.sprite_frames.has_animation(desired_animation_name):
			anim.play(desired_animation_name)


func die(damage: int):
	current_health -= damage
	if current_health <= 0:
		current_health = 0
		queue_free.call_deferred()
	update_health_display()


func collect_item(what_item: String) -> void:
	print("player collected %s" % [what_item])

	if what_item == "potion":
		current_health += 1
		if current_health > max_health:
			current_health = max_health
		update_health_display()



func update_health_display() -> void:
	for child: Control in player_hearts_container.get_children():
		child.visible = current_health > child.get_index()
