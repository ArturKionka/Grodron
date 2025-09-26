extends CharacterBody2D

@onready var navigation_agent_2d: NavigationAgent2D = $NavigationAgent2D

@export var movement_speed = 100.0

func _ready() -> void:
	# Ustawienia agenta (ważne, żeby agent wiedział jak się „odsuwać” od przeszkód)
	navigation_agent_2d.radius = 8.0
	navigation_agent_2d.avoidance_enabled = true

func _input(event):
	# Kliknięcie myszką ustawia cel
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		var target_pos = get_global_mouse_position()
		navigation_agent_2d.target_position = target_pos

func _physics_process(delta: float) -> void:
	# Jeśli agent nie ma już dokąd iść → nic nie rób
	if navigation_agent_2d.is_navigation_finished():
		velocity = Vector2.ZERO
		move_and_slide()
		return

	# Pobierz następny punkt ścieżki
	var next_path_position = navigation_agent_2d.get_next_path_position()

	# Wyznacz wektor ruchu w kierunku następnego punktu
	var new_velocity = global_position.direction_to(next_path_position) * movement_speed

	# Użyj unikania przeszkód, jeśli włączone
	if navigation_agent_2d.avoidance_enabled:
		navigation_agent_2d.set_velocity(new_velocity)
	else:
		_on_navigation_agent_2d_velocity_computed(new_velocity)

	move_and_slide()

# Funkcja wywoływana, gdy agent obliczy bezpieczną prędkość (z ominięciem przeszkód)
func _on_navigation_agent_2d_velocity_computed(safe_velocity: Vector2) -> void:
	velocity = safe_velocity
