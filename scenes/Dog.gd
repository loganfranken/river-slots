extends Node2D

signal selected(dog)

func select():
	$Selector.visible = true

func deselect():
	$Selector.visible = false

func swim():
	$AnimatedSprite2D.animation = "swimming"

func _on_character_body_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		emit_signal("selected", self)
