extends Node2D
var car_scene: PackedScene = preload("res://scenes/car.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass




func _on_finish_body_entered(body: Node2D) -> void:
	print(body)


func _on_car_timer_timeout() -> void:
	var car = car_scene.instantiate() as Area2D
	$Objects.add_child(car)
	 # Use global_position
