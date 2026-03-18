extends CharacterBody2D

@onready var projectile_scene = preload("res://Scenes/player_projectile.tscn")

@export var move_speed = 300.0
@export var projectile_speed = 1000.0

func _input(event):
	var mouse_pos = get_global_mouse_position()
	$Sprite.look_at(mouse_pos)
	$Sprite.flip_h = mouse_pos.x > position.x
	if !$Sprite.flip_h:
		$Sprite.rotation -= PI

func _physics_process(delta):
	var direction = Vector2(Input.get_axis("left", "right"), Input.get_axis("up", "down")).normalized()
	if direction:
		velocity = direction * move_speed
	else:
		velocity.x = move_toward(velocity.x, 0, move_speed)
		velocity.y = move_toward(velocity.y, 0, move_speed)
	
	if Input.is_action_just_pressed("shoot") and %ShootCooldown.is_stopped():
		%ShootCooldown.start()
		$AnimationPlayer.play("shoot")
		
	if Input.is_key_pressed(KEY_0):
		%Shader.set_instance_shader_parameter("allow_bitmap", 1)
	
	move_and_slide()


func shoot():
	var projectile: RigidBody2D = projectile_scene.instantiate()
	projectile.global_position = global_position
	get_parent().add_child(projectile)
	projectile.apply_impulse(global_position.direction_to(get_global_mouse_position()) * projectile_speed)

func unlock_colour(col):
	%Shader.set_instance_shader_parameter("allow_bitmap", %Shader.get_instance_shader_parameter("allow_bitmap") | col)
