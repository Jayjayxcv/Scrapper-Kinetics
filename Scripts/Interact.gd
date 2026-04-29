@tool
extends StaticBody3D
@onready var roomLights: allGreen = $".."
@onready var lightOne: MeshInstance3D = $"../Light"
@onready var lightTwo: MeshInstance3D = $"../Light2"
@onready var lightThree: MeshInstance3D = $"../Light3"
@onready var lightFour: MeshInstance3D =  $"../Light4"
@onready var lightFive: MeshInstance3D = $"../Light5"
@onready var lightOneMat: StandardMaterial3D = unique_mesh(lightOne)
@onready var lightTwoMat: StandardMaterial3D = unique_mesh(lightTwo)
@onready var lightThreeMat: StandardMaterial3D = unique_mesh(lightThree)
@onready var lightFourMat: StandardMaterial3D = unique_mesh(lightFour)
@onready var lightFiveMat: StandardMaterial3D = unique_mesh(lightFive)


@export_tool_button("TestButton")
var test_button_one: Callable = test_func_one

@export_tool_button("ResetLights")
var reset_button_active: Callable = reset_button
func pressed()-> void:
	if name == "Button1":
		roomLights.lightTwo= !roomLights.lightTwo;
		roomLights.lightFive = !roomLights.lightFive;
	elif name == "Button2":
		roomLights.lightTwo = !roomLights.lightTwo;
		roomLights.lightThree = !roomLights.lightThree;
		roomLights.lightFive = !roomLights.lightFive;
	elif name == "Button3":
		roomLights.lightOne= !roomLights.lightOne;
		roomLights.lightFour = !roomLights.lightFour;
	elif name == "Button4":
		roomLights.lightOne = !roomLights.lightOne;
		roomLights.lightThree = !roomLights.lightThree;
		roomLights.lightFour = !roomLights.lightFour;
	if roomLights.lightOne == true:
		lightOneMat.albedo_color = Color.GREEN;
	elif roomLights.lightOne == false:
		lightOneMat.albedo_color = Color.RED;
	if roomLights.lightTwo == true:
		lightTwoMat.albedo_color = Color.GREEN;
	elif roomLights.lightTwo == false:
		lightTwoMat.albedo_color = Color.RED;
	if roomLights.lightThree == true:
		lightThreeMat.albedo_color = Color.GREEN;
	elif roomLights.lightThree == false:
		lightThreeMat.albedo_color = Color.RED;
	if roomLights.lightFour == true:
		lightFourMat.albedo_color = Color.GREEN;
	elif roomLights.lightFour == false:
		lightFourMat.albedo_color = Color.RED;
	if roomLights.lightFive == true:
		lightFiveMat.albedo_color = Color.GREEN;
	elif roomLights.lightFive == false:
		lightFiveMat.albedo_color = Color.RED;
func test_func_one()-> void:
	pressed()
	lightOne.material_override = lightOneMat
	lightTwo.material_override = lightTwoMat
	lightThree.material_override = lightThreeMat
	lightFour.material_override = lightFourMat
	lightFive.material_override = lightFiveMat

func reset_button()-> void:
	reset_light()
	lightOne.material_override = lightOneMat
	lightTwo.material_override = lightTwoMat
	lightThree.material_override = lightThreeMat
	lightFour.material_override = lightFourMat
	lightFive.material_override = lightFiveMat
func unique_mesh(currentMesh: MeshInstance3D)-> StandardMaterial3D:
	var mat: Material = currentMesh.get_active_material(0).duplicate()
	currentMesh.set_surface_override_material(0,mat)
	return mat

func reset_light()-> void:
	roomLights.lightOne = false;
	roomLights.lightTwo = false;
	roomLights.lightThree = false;
	roomLights.lightFour = false;
	roomLights.lightFive = false;
	if roomLights.lightOne == true:
		lightOneMat.albedo_color = Color.GREEN;
	elif roomLights.lightOne == false:
		lightOneMat.albedo_color = Color.RED;
	if roomLights.lightTwo == true:
		lightTwoMat.albedo_color = Color.GREEN;
	elif roomLights.lightTwo == false:
		lightTwoMat.albedo_color = Color.RED;
	if roomLights.lightThree == true:
		lightThreeMat.albedo_color = Color.GREEN;
	elif roomLights.lightThree == false:
		lightThreeMat.albedo_color = Color.RED;
	if roomLights.lightFour == true:
		lightFourMat.albedo_color = Color.GREEN;
	elif roomLights.lightFour == false:
		lightFourMat.albedo_color = Color.RED;
	if roomLights.lightFive == true:
		lightFiveMat.albedo_color = Color.GREEN;
	elif roomLights.lightFive == false:
		lightFiveMat.albedo_color = Color.RED;
