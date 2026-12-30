extends CharacterBody3D
@export var speed: float = 4.0
@export var mouse_sensitivity: float = 0.002

@onready var head = $Head
@onready var flashlight = $Head/SpotLight3D
@onready var raycast = $Head/RayCast3D

func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	var input_dir = Input.get_vector(
		"move_left", "move_right",
		"move_forward", "move_back"
	)	
	
	var direction = (
		transform.basis * Vector3(input_dir.x, 0, input_dir.y)
	).normalized()
	
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	move_and_slide()

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
func _unhandled_input(event: InputEvent) -> void:
		if event.is_action_pressed("ui_cancel"):
					Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
		if event.is_action_pressed("flashlight"):
				flashlight.visible = not flashlight.visible
					
		if event is InputEventMouseMotion:
			
			
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
				rotate_y(-event.relative.x * mouse_sensitivity)
				
				head.rotate_x(-event.relative.y * mouse_sensitivity)
				
				head.rotation.x = clamp(
					head.rotation.x,
					deg_to_rad(-80),
					deg_to_rad(80)
								)

				
				
				if event is InputEventMouseButton:
					if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
						Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
				
				if event.is_action_pressed("interact"):
					if raycast.is_colliding():
						var target = raycast.get_collider()
						
						if target.has_method("instract"):
							target.interact()
							
