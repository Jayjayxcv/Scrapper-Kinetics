class_name RoomSegment
extends Node3D

@export var exit_points: Array[Marker3D] = []

func get_exits() -> Array[Marker3D]:
	return exit_points

@export var cells: Array[Marker3D] = []

func get_cells() -> Array[Marker3D]:
	return cells

@export var walls: Array[Marker3D] = []

func get_walls() -> Array[Marker3D]:
	return walls
