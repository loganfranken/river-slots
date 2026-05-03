extends CharacterBody2D

signal selected(dog)

var _is_swimming = false

func _physics_process(_delta: float) -> void:
	if position.y > 700:
		queue_free()
	
	if(_is_swimming):
		velocity.x = randf_range(30.0, 50.0)
		velocity.y = randf_range(0, 10.0)
		
		if position.x > 1200:
			position.x = -80
			
		if position.y > 560:
			$AnimatedSprite2D.animation = "default"
			_is_swimming = false
			velocity.x = 0
			velocity.y = 100.0
	
	move_and_slide()

func select():
	$Selector.visible = true

func deselect():
	$Selector.visible = false

func swim():
	$AnimatedSprite2D.animation = "swimming"
	_is_swimming = true
	
func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if _is_swimming:
		return
	
	if event is InputEventMouseButton and event.is_pressed():
		emit_signal("selected", self)
