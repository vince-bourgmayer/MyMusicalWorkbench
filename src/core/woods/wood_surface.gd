# -----------------------------------------------------------------------------
# wood_surface.gd
# Copyright (c) 2026 Vincent Bourgmayer
# License: MIT
# -----------------------------------------------------------------------------
extends RefCounted
class_name WoodSurface

var _painter : WoodTexturePainter

func _init(size: Vector2):
	# R channel is for raw wood data
	# G channel is for pencil mark data
	_painter = WoodTexturePainter.new(size, Image.FORMAT_RG8)

func get_data() -> WoodTexturePainter:
	return _painter
