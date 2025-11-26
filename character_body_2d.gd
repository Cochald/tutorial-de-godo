extends CharacterBody2D

var Speed = 10000
var gravity = 32000


func Movimento(delta: float) -> void:
	
	
	if Input.is_action_pressed("ui_right"):
		velocity.x = Speed * delta
		pass
	elif Input.is_action_pressed("ui_left"):
		velocity.x = -Speed * delta
		pass
	else:
		velocity.x = 0
		pass
	pass



func _physics_process(delta: float) -> void:
	
	Movimento(delta)
	
	
	if is_on_floor():
		if Input.is_action_just_pressed("ui_up"):
			velocity.y -= 335
			get_tree().reload_current_scene()
		if Input.is_action_pressed("ui_up"):
			gravity = 529 
		
	if Input.is_action_just_released("ui_up"):
			gravity = 1050
	
	
	
	velocity.y += gravity * delta
	
	move_and_slide()
	
	pass











func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("hit_kill"):
		get_tree().reload_current_scene()
	
			
		pass
	pass 
