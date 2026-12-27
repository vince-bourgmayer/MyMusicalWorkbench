# -----------------------------------------------------------------------------
# pencil_operation.gd
# Copyright (c) 2026 Vincent Bourgmayer
# License: MIT
# -----------------------------------------------------------------------------
extends WoodOperation
class_name PencilOperation

var _pencil_diameter: Vector2i
var _from: Vector2
var _to: Vector2

var _toolEffect = func (old_pixel_color: Color) -> Color:
	old_pixel_color.g = 1.0
	return old_pixel_color

func _init(from: Vector2, to: Vector2, diameter: int):
	_from = from
	_to = to
	_pencil_diameter = Vector2i(diameter, diameter)

func apply_to_surface(current: WoodSurface) -> bool:
	if _from == _to:
		return false
	return current.get_data().draw_line(_from, _to, _pencil_diameter, _toolEffect)
