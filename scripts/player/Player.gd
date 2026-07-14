extends CharacterBody3D

@onready var crosshair = $CanvasLayer/Crosshair

@export var speed: float = 10.0
@export var mouse_sensitivity: float = 0.002


# задел под гравитацию
@export var gravity_enabled: bool = true
@export var gravity: float = 20.0


var gravity_velocity: float = 1.0

@onready var camera_pivot = $CameraPivot
@onready var ray = $CameraPivot/Camera3D/RayCast3D


var mouse_locked := true


func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func get_interactable(node: Node) -> Interactable:
	while node:
		if node is Interactable:
			return node
		node = node.get_parent()
	return null

func _input(event):
	if event.is_action_pressed("interact"):

		if ray.is_colliding():

			var interactable = get_interactable(ray.get_collider())

			if interactable:
				interactable.interact(self)

	# вращение мышью
	if event is InputEventMouseMotion and mouse_locked:

		rotate_y(
			-event.relative.x * mouse_sensitivity
		)

		camera_pivot.rotate_x(
			-event.relative.y * mouse_sensitivity
		)


		# ограничение взгляда вверх/вниз
		camera_pivot.rotation.x = clamp(
			camera_pivot.rotation.x,
			deg_to_rad(-85),
			deg_to_rad(85)
		)


	# отпускание мыши
	if event.is_action_pressed("ui_cancel"):

		mouse_locked = !mouse_locked

		if mouse_locked:
			Input.set_mouse_mode(
				Input.MOUSE_MODE_CAPTURED
			)
		else:
			Input.set_mouse_mode(
				Input.MOUSE_MODE_VISIBLE
			)



func _physics_process(delta):

	var direction = Vector3.ZERO


	# стрелки + WASD
	if Input.is_action_pressed("ui_up"):
		direction -= transform.basis.z

	if Input.is_action_pressed("ui_down"):
		direction += transform.basis.z

	if Input.is_action_pressed("ui_left"):
		direction -= transform.basis.x

	if Input.is_action_pressed("ui_right"):
		direction += transform.basis.x



	# нормализация диагонального движения
	if direction.length() > 0:
		direction = direction.normalized()


	# движение относительно взгляда
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed



	# задел под гравитацию
	if gravity_enabled:

		if not is_on_floor():
			gravity_velocity -= gravity * delta
		else:
			gravity_velocity = 0

	else:

		# свободное движение в воздухе
		gravity_velocity = 0



	velocity.y = gravity_velocity


	move_and_slide()

	if ray.is_colliding():
		var interactable = get_interactable(ray.get_collider())

		if interactable:
			crosshair.visible = true
		else:
			crosshair.visible = false
