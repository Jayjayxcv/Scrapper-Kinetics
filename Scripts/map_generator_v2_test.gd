extends Node3D


@export var random_seed: int = 0   # 0 = random each run

@export var standardRooms: Array[PackedScene] = [] # Standard rooms can connect to any cluster type until that cluster is "started".
@export var redRooms: Array[PackedScene] = [] # Colored rooms only connect to matching-color doors.
@export var greenRooms: Array[PackedScene] = []
@export var blueRooms: Array[PackedScene] = []

@export var dead_end: PackedScene # dead end, not permanent
@export var space_tile: PackedScene
@export var closing_rooms: Array[PackedScene] = []
@export var first_door: Marker3D
@export var start_walls: Array[Marker3D]

var doors: Array[Dictionary] = [] # Dictionary are: { "transform": Transform3D, "type": String } temporary types are: "standard", "red", "green", "blue"
var walls: Array[Vector3i] = [] # not all walls, just exposed ones
var exteriors: Array[Vector3i] = [] 

@export var goal_rooms: int = 10 # how many rooms the map should have
var rooms: int = 2 # counts rooms that will be placed but aren't yet

var grid_map: Array[Vector3i]
@export var first_cell: Marker3D # Start room cell
var cell_size: float = 1.0    # The physical size of one grid unit

var grid_pos: Vector3i

# Tracks whether the type has a room placed.
var red_placed: bool = false
var green_placed: bool = false
var blue_placed: bool = false

@export var uniqueRooms: Array[PackedScene] = []
var placed_unique: Array[PackedScene] = []

@export var requiredRooms: Array[PackedScene] = []
var placed_required: Array[PackedScene] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	initialize_generator()
	main_generation()
	close_ends()

func initialize_generator() -> void:
	print("Goal rooms: ", goal_rooms)
	print("Starting rooms count: ", rooms)
	
	if standardRooms.is_empty():
		push_warning("No standard prefabs assigned!")
	
	if random_seed != 0:
		seed(random_seed)
		print("Using seed: ", random_seed)
	else:
		randomize()
		
	if first_door:
		doors.append({ "transform": first_door.global_transform, "type": "standard" })
		print("First door added at: ", first_door.global_transform.origin)
	else:
		push_error("Missing start 'ExitDoor'")
		
	for x in start_walls:
		grid_pos = marker3d_to_vector3i(x)
		walls.append(grid_pos)
		
	grid_pos = marker3d_to_vector3i(first_cell)
	grid_map.append(grid_pos)
	print("First cell added at: ", grid_pos)

# Standard doors can have all kinds of rooms if that kind doesnt already exist, special kinds of doors only place their kind of room
func build_room_pool(door_type: String) -> Array[PackedScene]: # Standard doors can have all kinds if that kind doesnt already exist, special kinds of doors  
	var pool: Array[PackedScene] = []
	
	if door_type == "standard":
		pool.append_array(standardRooms)
		# Colors to be replaced with sections such as bridge, engineering, or other
		if not red_placed:
			pool.append_array(redRooms)
		if not green_placed:
			pool.append_array(greenRooms)
		if not blue_placed:
			pool.append_array(blueRooms)
	elif door_type == "red":
		pool.append_array(redRooms)
	elif door_type == "green":
		pool.append_array(greenRooms)
	elif door_type == "blue":
		pool.append_array(blueRooms)
	
	var filtered: Array[PackedScene] = []
	for p: PackedScene in pool:
		if not (uniqueRooms.has(p) and placed_unique.has(p)):
			filtered.append(p)
	pool = filtered
	pool.append_array(requiredRooms)
	
	if rooms > goal_rooms:
		if dead_end_failed:
			pool.clear()
			pool.append_array(closing_rooms)
			dead_end_failed = false
		elif !dead_end_failed:
			pool.clear()
			pool.append(dead_end)
		
	
	return pool
	
func get_missing_required() -> Array[PackedScene]:
	var missing: Array[PackedScene] = []
	for r in requiredRooms:
		if not placed_required.has(r):
			missing.append(r)
	return missing

func get_exit_type(exit_data: Dictionary) -> String:
	if exit_data is Dictionary and exit_data.has("type"):
		return exit_data["type"]
	return "standard"

func get_exit_marker(exit_data: Dictionary) -> Marker3D:
	return exit_data["marker"]

# Returns the room type for a given PackedScene by checking which pool it belongs to.
func get_room_type(prefab: PackedScene) -> String:
	if redRooms.has(prefab):
		return "red"
	if greenRooms.has(prefab):
		return "green"
	if blueRooms.has(prefab):
		return "blue"
	return "standard"

# Marks a color cluster as started when a colored room is placed.
func mark_color_placed(room_type: String) -> void:
	match room_type:
		"red":   red_placed = true
		"green": green_placed = true
		"blue":  blue_placed = true

func _all_required_placed() -> bool:
	for r in requiredRooms:
		if not placed_required.has(r):
			return false
	return true
#   IMMPORTANT LOGIC FLAW CAN CAUSE INFINITE LOOP - potential fix would be randomize a list of doors and cycle through themwith an error if it doesnt work rather than picking random each time
@export var max_iterations: int = 1000
# temp solution end if it doesnt work

func main_generation() -> void:
	var iteration: int = 0
	print("\nIntermediate rooms placement start")
	while rooms <= goal_rooms or not _all_required_placed():
		iteration += 1
		if iteration > max_iterations:
			push_warning("Map generation hit max iterations! Required rooms placed: ", placed_required.size(), "/", requiredRooms.size())
			break
		print("\nLoop count: ", iteration)
		print("Current rooms: ", rooms, " / ", goal_rooms)
		print("Available doors: ", doors.size())
		
		if doors.size() == 0:
			break
			
		var door_idx: int = randi() % doors.size()
		var door_entry: Dictionary = doors[door_idx]
		room_check(door_entry, door_idx)
		
		

func room_check(door_entry: Dictionary, door_idx: int) -> void:
	var prefab: PackedScene
	var instance: RoomSegment
	var door_transform: Transform3D = door_entry["transform"]
	var door_type: String = door_entry["type"]
	print("Next door position: ", door_transform.origin, " type: ", door_type)
	
	
	
	
	var rooms_to_try: Array[PackedScene] = build_room_pool(door_type).duplicate()
	
	while rooms_to_try.size() > 0:
		print("Rooms to try: ", rooms_to_try.size())
		
		var fits: bool = true
		
		var prefab_pick: int = randi() % rooms_to_try.size()
		prefab = rooms_to_try[prefab_pick]
		instance = prefab.instantiate() as RoomSegment
		add_child(instance)
		instance.global_transform = door_transform
		print("Room placed at: ", instance.global_transform.origin)
		
		var needed_cells: Array[Vector3i] = []
		var test_walls: Array[Vector3i] = []
		var test_doors: Array[Vector3i] = []
		var test_exteriors: Array[Vector3i] = []
		
		# Check if cells in the new room would overlap
		for cell in instance.get_cells():
			grid_pos = marker3d_to_vector3i(cell)
			needed_cells.append(grid_pos)
		for cell in needed_cells:
			if grid_map.has(cell):
				print("Room overlap at: ", cell)
				fits = false
			if cell.x < 0:
				print("Room outside map at: ", cell)
				fits = false
		
		# Check if walls in the new room would cover an existing door
		for wall in instance.get_walls():
			grid_pos = marker3d_to_vector3i(wall)
			test_walls.append(grid_pos)
		for existing_door in doors:
			var existing_door_pos: Vector3i = transform3d_to_vector3i(existing_door["transform"] as Transform3D)
			if test_walls.has(existing_door_pos):
				print("Wall covers door at: ", existing_door_pos)
				fits = false
		
		# Check if doors in the new room would be covered by an existing wall
		for exit_data: Dictionary in instance.get_exits():
			var exit_marker: Marker3D = get_exit_marker(exit_data)
			grid_pos = marker3d_to_vector3i(exit_marker)
			test_doors.append(grid_pos)
		for test_door_pos in test_doors:
			if walls.has(test_door_pos):
				print("Door blocked by wall at: ", test_door_pos)
				fits = false
			if exteriors.has(test_door_pos):
				print("Door blocked by exterior at: ", test_door_pos)
				fits = false
				
		# Check if room has exteriors, and if it does if they fits
		for exterior in instance.get_exterior():
			grid_pos = marker3d_to_vector3i(exterior)
			test_exteriors.append(grid_pos)
		for existing_door in doors:
			var existing_door_pos: Vector3i = transform3d_to_vector3i(existing_door["transform"] as Transform3D)
			if test_exteriors.has(existing_door_pos):
				print("exterior covers door at: ", existing_door_pos)
				fits = false
		
		
		# Check if room has -x facing exteriors, and if it does if they have acces to the exterior
		var reachExterior: bool = false
		var openSegment: Array[RoomSegment]
		needed_cells = []
		test_exteriors = []
		for exterior in instance.get_exterior():
			if is_facing_neg_x(exterior):
				reachExterior = false
				var nextExt: Marker3D = exterior
				var space_iter: int = 0
				while !reachExterior:
					space_iter += 1
					if space_iter > 100:
						push_warning("Space tile chain exceeded limit")
						fits = false
						break
					openSegment.append(space_tile.instantiate() as RoomSegment)
					var x: RoomSegment = openSegment.back()
					add_child(x)
					openSegment.back().global_transform = nextExt.global_transform
					print("Room placed at: ", openSegment.back().global_transform.origin)
					
					for exteriorb in exteriors:
						if marker3d_to_vector3i(nextExt) == exteriorb:
							reachExterior = true
							break
					for exteriorb in test_exteriors:
						if marker3d_to_vector3i(nextExt) == exteriorb:
							reachExterior = true
							break
					
					if reachExterior:
						break
					
					for cell in x.get_cells():
						grid_pos = marker3d_to_vector3i(cell)
						needed_cells.append(grid_pos)
					for cell in needed_cells:
						if grid_map.has(cell) && !reachExterior:
							print("Room overlap at: ", cell)
							fits = false
						if cell.x < 0:
							print("Made it outside map at: ", cell)
							reachExterior = true
							break
							
					# Check if room has exteriors, and if it does if they fits
					for exteriorB in x.get_exterior():
						grid_pos = marker3d_to_vector3i(exteriorB)
						test_exteriors.append(grid_pos)
					for existing_door in doors:
						var existing_door_pos: Vector3i = transform3d_to_vector3i(existing_door["transform"] as Transform3D)
						if test_exteriors.has(existing_door_pos):
							print("exterior covers door at: ", existing_door_pos)
							fits = false
					
					for b in x.get_exterior():
						if is_facing_neg_x(b):
							nextExt = b
					
					if !fits:
						break
			if !fits:
				break
					
		
		# Place the room in the scene
		if fits:
			print("Room fits")
			var room_type: String = get_room_type(prefab)
			mark_color_placed(room_type)
			if uniqueRooms.has(prefab):
				placed_unique.append(prefab)
			#if requiredRooms.has(prefab) and not placed_required.has(prefab):
				#placed_required.append(prefab)
			if requiredRooms.has(prefab):
				requiredRooms.erase(prefab)
				
			var pair: PackedScene = instance.get_pair()
			#if pair != null and not requiredRooms.has(pair):
			if pair != null:
				requiredRooms.append(pair)
			
			print("Door count: ", doors.size())
			doors.remove_at(door_idx)
			print("Becomes door count: ", doors.size())
			
			# Add new room cells to permanent cells
			for cell in instance.get_cells():
				grid_pos = marker3d_to_vector3i(cell)
				grid_map.append(grid_pos)
				print("New cell at: ", grid_pos)
			print("Added ", instance.get_cells().size(), " cells. Total cells: ", grid_map.size())
			
			# Add new room cells to permanent cells
			for cell in needed_cells:
				grid_map.append(cell)
				print("New cell at: ", cell)
			print("Added ", needed_cells.size(), " cells. Total cells: ", grid_map.size())
			
			# Add new exit doors to, and remove paired exit doors from, doors list
			for exit_data: Dictionary in instance.get_exits():
				var exit_marker: Marker3D = get_exit_marker(exit_data)
				var exit_type: String = get_exit_type(exit_data)
				var is_new: bool = true
				var new_exit_pos: Vector3i = marker3d_to_vector3i(exit_marker)
				
				var i: int = 0
				while i < doors.size():
					var existing_door_pos: Vector3i = transform3d_to_vector3i(doors[i]["transform"] as Transform3D)
					if existing_door_pos == new_exit_pos:
						doors.remove_at(i)
						rooms -= 1
						is_new = false
						print("Door pair at: ", new_exit_pos, ", Expected room count: ", rooms)
						
						break
					else:
						i += 1
				
				if is_new:
					doors.append({ "transform": exit_marker.global_transform, "type": exit_type })
					rooms += 1
					print("New door at: ", new_exit_pos, " type: ", exit_type, ", Expected room count: ", rooms)
			
			# Add new exposed walls, remove covered walls
			for x in instance.get_walls():
				var is_new: bool = true
				var new_wall_pos: Vector3i = marker3d_to_vector3i(x)
				var i: int = 0
				while i < walls.size():
					if new_wall_pos == walls[i]:
						walls.remove_at(i)
						is_new = false
						break
					else:
						i += 1
				if is_new:
					walls.append(new_wall_pos)
			
			# Add new exposed exteriors, remove covered exteriors
			for x in test_exteriors:
				var is_new: bool = true
				var new_wall_pos: Vector3i = x
				var i: int = 0
				while i < walls.size():
					if new_wall_pos == walls[i]:
						walls.remove_at(i)
						is_new = false
						break
					else:
						i += 1
				if is_new:
					exteriors.append(new_wall_pos)
					
			return
		else:
			for seg in openSegment:
				seg.queue_free()
			instance.queue_free()
			rooms_to_try.remove_at(prefab_pick)
	dead_end_failed = true

var dead_end_failed: bool

func close_ends() -> void:
	print("Intermediate rooms placed, doors remaining: ", doors.size(), ", Final expected room count: ", rooms)
	# Add dead end rooms until all doors are connected.
	# Dead ends ignore door type.
	dead_end_failed = false
	var iteration: int = 0
	while doors.size() > 0:
		var door_idx: int = randi() % doors.size()
		room_check(doors[door_idx], door_idx)
		iteration += 1
		if iteration > max_iterations:
			push_warning("Map generation hit max iterations! Required rooms placed: ", placed_required.size(), "/", requiredRooms.size())
			break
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
func _process(_delta: float) -> void:
	pass

func is_facing_neg_x(marker: Marker3D) -> bool:
	# Get the marker's forward direction in world space
	var forward: Vector3 = marker.global_transform.basis.x
	
	# Round to nearest cardinal direction
	var dir: Vector3i = Vector3i(
		int(round(forward.x) as float),
		int(round(forward.y) as float),
		int(round(forward.z) as float)
	)
	
	return dir == Vector3i(-1, 0, 0)
