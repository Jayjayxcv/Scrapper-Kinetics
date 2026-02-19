extends Node3D

@export var random_seed: int = 0   # 0 = random each run

@export var prefabs: Array[PackedScene] = [] # add room options to this
@export var dead_end: PackedScene # dead end, not permanent
@export var first_door: Marker3D
@export var start_walls: Array[Marker3D]
var doors: Array[Transform3D] = [] # not all doors, just unconneced ones
var walls: Array[Vector3i] = [] # not all walls, just exposed ones

@export var goal_rooms: int = 10 # how many rooms the map should have
var rooms: int = 2 # counts rooms that will be placed but arent yet 

var grid_map: Array[Vector3i]
@export var first_cell: Marker3D # Start room cell
var cell_size: float = 1.0    # The physical size of one grid unit

var grid_pos: Vector3i

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	initialize_generator()
	main_generation()
	close_ends()

func initialize_generator() -> void:
	print("Goal rooms: ", goal_rooms)
	print("Starting rooms count: ", rooms)
	
	if prefabs.is_empty():
		push_warning("No prefabs assigned!")
		return
		
	if random_seed != 0:
		seed(random_seed)
		print("Using seed: ", random_seed)
	else:
		randomize()
		
	if first_door:
		doors.append(first_door.global_transform)
		print("First door added at: ", first_door.global_transform.origin)
	else:
		push_error("Missing start 'ExitDoor'")
		
	for x in start_walls:
		grid_pos = marker3d_to_vector3i(x)
		#grid_pos = Vector3i(
			#int(round(x.global_transform.origin.x / cell_size) as float), # x from start_walls is a marker3d
			#int(round(x.global_transform.origin.y / cell_size) as float),
			#int(round(x.global_transform.origin.z / cell_size) as float)
		#)
		walls.append(grid_pos)
		
	grid_pos = marker3d_to_vector3i(first_cell)
	#grid_pos = Vector3i(
		#int(round(first_cell.global_transform.origin.x / cell_size) as float), # first_cell is a marker3d
		#int(round(first_cell.global_transform.origin.y / cell_size) as float),
		#int(round(first_cell.global_transform.origin.z / cell_size) as float)
	#)
	grid_map.append(grid_pos)
	print("First cell added at: ", grid_pos)

func main_generation() -> void:
	var iteration: int = 0
	print("\nIntermediate rooms placement start")
	while rooms <= goal_rooms:
		iteration += 1
		print("\nLoop count: ", iteration)
		print("Current rooms: ", rooms, " / ", goal_rooms)
		print("Available doors: ", doors.size())
		
		if doors.size() == 0:
			break
		
		var prefab: PackedScene # prefab to attempt to place
		var instance: RoomSegment # instance of the room from the prefab
		#var solid_walls: Array[Vector3i] = [] # should hold the global locations of the solid walls placed rooms
		var door: int = randi() % doors.size() # picks a random door to try and place a room at
		print("Next door position: ", doors[door].origin)
		
		#var rooms_to_try: Array[PackedScene] = prefabs # makes rooms_to_try and prefabs shared ... BAD dont do this in the future
		var rooms_to_try: Array[PackedScene] = prefabs.duplicate() # makes rooms_to_try a copy of prefabs ... the right way to do this
		while rooms_to_try.size() > 0:
			print("Rooms to try: ", rooms_to_try.size())
			
			var fits: bool = true # if the room fits in the attempted location
		
			var prefab_pick: int = randi() % rooms_to_try.size()
			prefab = rooms_to_try[prefab_pick]
			instance = prefab.instantiate() as RoomSegment
			add_child(instance) # line 70, getting an error
			instance.global_transform = doors[door]
			print("Room placed at: ", instance.global_transform.origin)
			
			var needed_cells: Array[Vector3i] = [] # should hold the global locations of the cells from the room from the prefab
			var test_walls: Array[Vector3i] = [] # should hold the global locations of the solid walls from the room from the prefab
			var test_doors: Array[Vector3i] = [] # should hold the global locations of the doors from the room from the prefab
			
			# check if cells in the new room would overlap
			for cell in instance.get_cells():
				grid_pos = marker3d_to_vector3i(cell)
				#grid_pos = Vector3i(
					#int(round(cell.global_transform.origin.x / cell_size) as float), # cell from get_cells is a marker3d
					#int(round(cell.global_transform.origin.y / cell_size) as float),
					#int(round(cell.global_transform.origin.z / cell_size) as float)
				#)
				needed_cells.append(grid_pos)
			for cell in needed_cells:
				if grid_map.has(cell):
					print("Room overlap at: ", cell)
					fits = false
			
			# check if walls in the new room would cover an existing door
			for wall in instance.get_walls():
				grid_pos = marker3d_to_vector3i(wall)
				#grid_pos = Vector3i(
					#int(round(wall.global_transform.origin.x / cell_size) as float), # wall from get_walls is a marker3d
					#int(round(wall.global_transform.origin.y / cell_size) as float),
					#int(round(wall.global_transform.origin.z / cell_size) as float)
				#)
				test_walls.append(grid_pos)
			for test_door in doors:
				var test_door_pos: Vector3i = transform3d_to_vector3i(test_door)
				#var test_door_pos: Vector3i = Vector3i(
					#int(round(test_door.origin.x / cell_size) as float), # test_door from doors is a transform3d
					#int(round(test_door.origin.y / cell_size) as float),
					#int(round(test_door.origin.z / cell_size) as float)
				#)
				if test_walls.has(test_door_pos):
					print("Wall covers door at: ", test_door_pos)
					fits = false
			
			# check if doors in the new room would be covered by an existing wall
			for test_door in instance.get_exits():
				grid_pos = marker3d_to_vector3i(test_door)
				#grid_pos = Vector3i(
					#int(round(test_door.global_transform.origin.x / cell_size) as float), # test_door from get_exits is a marker3d
					#int(round(test_door.global_transform.origin.y / cell_size) as float),
					#int(round(test_door.global_transform.origin.z / cell_size) as float)
				#)
				test_doors.append(grid_pos)
			for test_door in test_doors:
				if walls.has(test_door):
					print("Door blocked by wall at: ", test_door)
					fits = false
			
			# places the room in the scene
			if fits:
				print("Room fits")
				print("Door count: ", doors.size())
				doors.remove_at(door)
				print("Becomes door count: ", doors.size())
				
				# add new room cells to permanent cells
				for cell in instance.get_cells():
					grid_pos = marker3d_to_vector3i(cell)
					#grid_pos = Vector3i(
						#int(round(cell.global_transform.origin.x / cell_size) as float), # cell from get_cells is a marker3d
						#int(round(cell.global_transform.origin.y / cell_size) as float),
						#int(round(cell.global_transform.origin.z / cell_size) as float)
					#)
					grid_map.append(grid_pos)
					print("New cell at: ", grid_pos)
				print("Added ", instance.get_cells().size(), " cells. Total cells: ", grid_map.size())
				
				# adds new rooms exit doors to, and remove paired exit doors from, doors list
				for x in instance.get_exits(): # for each new exit
					var is_new: bool = true
					var new_exit_pos: Vector3i = marker3d_to_vector3i(x)
					#var new_exit_pos: Vector3i = Vector3i(
						#int(round(x.global_transform.origin.x / cell_size) as float), # x from get_exits is a marker3d
						#int(round(x.global_transform.origin.y / cell_size) as float),
						#int(round(x.global_transform.origin.z / cell_size) as float)
					#)
					var i: int = 0
					while i < doors.size(): # for each old exit
						var test_door_pos: Vector3i = transform3d_to_vector3i(doors[i])
						#var test_door_pos: Vector3i = Vector3i(
							#int(round(doors[i].origin.x / cell_size) as float), # doors[i] from doors is a transform3d
							#int(round(doors[i].origin.y / cell_size) as float),
							#int(round(doors[i].origin.z / cell_size) as float)
						#)
						if test_door_pos == new_exit_pos: # if new exit lines up with old exit
							doors.remove_at(i)
							rooms -= 1
							is_new = false
							print("Door pair at: ", new_exit_pos, ", Expected room count: ", rooms)
							break
						else:
							i += 1
					if is_new:
						doors.append(x.global_transform)
						rooms = rooms + 1
						print("New door at: ", new_exit_pos, ", Expected room count: ", rooms)
				
				# add new room exposed walls, remove covered walls
				for x in instance.get_walls(): # for each new wall
					var is_new: bool = true
					var new_wall_pos: Vector3i = marker3d_to_vector3i(x)
					#var new_wall_pos: Vector3i = Vector3i(
						#int(round(x.global_transform.origin.x / cell_size) as float), # x from get_walls is a marker3d
						#int(round(x.global_transform.origin.y / cell_size) as float),
						#int(round(x.global_transform.origin.z / cell_size) as float)
					#)
					var i: int = 0
					while i < walls.size(): # for each old wall
						if new_wall_pos == walls[i]: # if new wall lines up with old wall
							walls.remove_at(i)
							is_new = false
							break
						else:
							i += 1
					if is_new:
						walls.append(new_wall_pos)
				break
			else:
				instance.queue_free()
				rooms_to_try.remove_at(prefab_pick)

func close_ends() -> void:
	print("Intermediate rooms placed, doors remaining: ", doors, ", Final expected room count: ", rooms)
	#Add dead end rooms untill all doors are connected
	while doors.size() > 0:
		var prefab: PackedScene = dead_end
		var instance: RoomSegment = prefab.instantiate() as RoomSegment 
		var door: int = randi() % doors.size() # random door
		var test_door_pos: Vector3i = transform3d_to_vector3i(doors[door])
		#var test_door_pos: Vector3i = Vector3i(
			#int(round(doors[door].origin.x / cell_size) as float), # doors[door] from doors is a transform3d
			#int(round(doors[door].origin.y / cell_size) as float),
			#int(round(doors[door].origin.z / cell_size) as float)
		#)
		print("Closing room at: ", test_door_pos)
		add_child(instance)
		instance.global_transform = doors[door]
		doors.remove_at(door)
	
	print("All rooms placed")

func marker3d_to_vector3i(a: Marker3D) -> Vector3i:
	var b: Vector3i = Vector3i(
		int(round(a.global_transform.origin.x / cell_size) as float),
		int(round(a.global_transform.origin.y / cell_size) as float),
		int(round(a.global_transform.origin.z / cell_size) as float)
	)
	return b
	
func transform3d_to_vector3i(a: Transform3D) -> Vector3i:
	var b: Vector3i = Vector3i(
		int(round(a.origin.x / cell_size) as float),
		int(round(a.origin.y / cell_size) as float),
		int(round(a.origin.z / cell_size) as float)
	)
	return b



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
