extends AnimatableBody2D

@export var move_distance: float = 150.0
@export var move_speed: float = 2.0

var start_position: Vector2
var time: float = 0.0

func _ready():
	start_position = position

func _physics_process(delta):
	time += delta * move_speed
	position.x = start_position.x + sin(time) * move_distance
