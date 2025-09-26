extends Node2D

@export var player_start: Vector2 = Vector2(1024, 1024)
var player: Node2D

func _ready() -> void:
	player = preload("res://scens/Player.tscn").instantiate()
	player.position = player_start
	add_child(player)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
		var world_pos = get_global_mouse_position()
		player.set_target(world_pos)
