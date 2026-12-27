# -----------------------------------------------------------------------------
# plane_operation.gd
# Copyright (c) 2026 Vincent Bourgmayer
# License: MIT
# -----------------------------------------------------------------------------
extends WoodOperation
class_name PlaneOperation

const BLADE_WIDTH := 34 #TODO: in future, this may depends of the plane
const CUT_PER_PRESSURE := 0.12  #TODO: in future, this may depends of the plane's settings

var _from: Vector2
var _to: Vector2
var _pressure := 0.0

func apply_to_surface(current: WoodSurface) -> bool:
	if _from == _to or _pressure == 0.0:
		return false

	var stroke_depth := maxf(_pressure * CUT_PER_PRESSURE, 1.0 / 255.0)

	var surface_effect := func(old_pixel_color: Color) -> Color:
		old_pixel_color.r = maxf(old_pixel_color.r - stroke_depth, 0.0)
		old_pixel_color.g = 0.0
		return old_pixel_color

	return current.get_data().draw_plane_stroke(_from, _to, BLADE_WIDTH, surface_effect)

func apply_to_thickness(_current: WoodThickness) -> bool:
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
