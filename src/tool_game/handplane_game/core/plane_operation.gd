# -----------------------------------------------------------------------------
# plane_operation.gd
# Copyright (c) 2026 Vincent Bourgmayer
# License: MIT
# -----------------------------------------------------------------------------
extends WoodOperation
class_name PlaneOperation

const PLANE_BRUSH : Vector2i = Vector2i(17, 3)

var _from: Vector2
var _to: Vector2
var _pressure := 0.0

func apply_to_surface(current: WoodSurface) -> bool:
	if _from == _to:
		return false
	return true
	
	var surface_effect := func(_old_pixel_color: Color) -> Color:
		return _old_pixel_color
	
	return current.get_data().draw_line(_from, _to, PLANE_BRUSH, surface_effect)

func apply_to_thickness(current: WoodThickness) -> bool:
	if _from == _to:
		return false
	return true

func _init(from: Vector2, to: Vector2, pressure: float) -> void:
	if from == null or to == null:
		#TODO throw an error
		pass
	_from = from
	_to = to
	_pressure = pressure
