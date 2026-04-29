@tool
class_name allGreen extends Node3D
@export var lightsGreen: bool = false;
@onready var exitDoor: sliding_door = $SlidingDoor
var lightOne: bool = false:
	set(light_One):
		lightOne = light_One
		lights_green();
		
var lightTwo: bool = false:
	set(light_Two):
		lightTwo = light_Two
		lights_green();
		
var lightThree: bool = false:
	set(light_Three):
		lightThree = light_Three
		lights_green();
		
var lightFour: bool = false:
	set(light_Four):
		lightFour = light_Four
		lights_green();
var lightFive: bool = false:
	set(light_Five):
		lightFive = light_Five
		lights_green();
func lights_green() -> void:
	print("light1 = " + str(lightOne) + " light2 = " + str(lightTwo) + " light3 = " + str(lightThree) + " light4 = " + str(lightFour) + " light5 = " + str(lightFive) )
	lightsGreen = lightOne and lightTwo and lightThree and lightFour and lightFive;
	print(str(lightsGreen))
	if(lightsGreen):
		exitDoor.open = true;
