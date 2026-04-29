class_name RoomSegment
extends Node3D

#@export var is_red: bool = false # types are: "standard", "red", "green", "blue"
#@export var is_green: bool = false
#@export var is_blue: bool = false
@export var exit_points: Array[Marker3D] = []
@export var exit_types: Array[String] = []  # matches index-for-index with exit_points

func get_exits() -> Array:
	var exits: Array = []
	for i in exit_points.size():
		exits.append({
			"marker": exit_points[i],
			"type": exit_types[i] if i < exit_types.size() else "standard"
		})
	return exits
	
#@export var exit_points: Array[Marker3D] = []
#
#func get_exits() -> Array[Marker3D]:
	#return exit_points

@export var cells: Array[Marker3D] = []

func get_cells() -> Array[Marker3D]:
	return cells

@export var walls: Array[Marker3D] = []

func get_walls() -> Array[Marker3D]:
	return walls

@export var exteriors: Array[Marker3D] = []

func get_exterior() -> Array[Marker3D]:
	return exteriors
	
@export var pair_room: PackedScene

func get_pair() -> PackedScene:
	return pair_room
