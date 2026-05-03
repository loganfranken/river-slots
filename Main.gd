extends Node2D

var _selected_dog

func _on_dog_selected(dog) -> void:
	if(_selected_dog != null):
		_selected_dog.deselect()
	
	_selected_dog = dog
	_selected_dog.select()
	
func _on_river_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		if(_selected_dog != null):
			_selected_dog.deselect()
			_selected_dog.position = event.position
			_selected_dog.swim()
			_selected_dog = null
			$Selector.visible = false
		
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		$Selector.position = event.position

func _on_river_mouse_entered() -> void:
	if _selected_dog != null:
		$Selector.visible = true

func _on_river_mouse_exited() -> void:
	$Selector.visible = false
