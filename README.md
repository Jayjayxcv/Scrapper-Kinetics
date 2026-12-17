# Scrapper Kinetics (Technical Prototype)

An unfinished 3D multiplayer sci-fi scavenging prototype built in **Godot 4 (GDScript)** as a collaborative project. This repository is preserved as a technical demo to showcase procedural 3D level generation and modular gameplay systems.

## Tech Stack
* **Engine:** Godot 4 (GDScript)
* **3D Assets:** Blender (`.blend` modular room and tunnel prefabs)

## My Contributions (Code Highlights)
* **3D Procedural Level Generator:** Grid-based (`Vector3i`) 3D room layout generator supporting single- and multi-cell prefabs, verticality, room-type clustering, and paired-room placement constraints.
  * [`Scripts/map_generator_v2.gd`](Scripts/map_generator_v2.gd) — Main procedural generation algorithm
  * [`Scripts/room_manager.gd`](Scripts/room_manager.gd) — Room segment and layout management
* **World & Gameplay Systems:** Game state management, scoring, and objective tracking.
  * [`Scripts/ScoreManager.gd`](Scripts/ScoreManager.gd)
  * [`Scripts/QuestTrackin.gd`](Scripts/QuestTrackin.gd)
* **Modular 3D Level Assets:** Custom Blender-to-Godot tunnel, bridge, reactor, and vertical room prefabs designed to snap cleanly into the procedural grid.
  * [`Prefabs/BridgeRooms/`](Prefabs/BridgeRooms/)

## Project Status
Archived prototype / technical demo. Contains work-in-progress test scenes and temporary development files left as-is from group development.
<img width="1021" height="624" alt="image" src="https://github.com/user-attachments/assets/b471ae3e-fcce-4066-9a24-00ce459c4f27" />
<img width="1131" height="622" alt="image" src="https://github.com/user-attachments/assets/b490e037-8eaa-4222-816a-aa3ad8eb1710" />
<img width="3838" height="1683" alt="image" src="https://github.com/user-attachments/assets/b1fa26da-813b-40a7-9d52-fcbf5b9d987e" />
