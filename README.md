# MeteorDodger

### This is a meteor dodging game, it is a very simple game made entirely by my effort including the assets which are drawn by me.

## How to play?

### Just dodge the fiery meteors by pressing your \[<--] \& \[-->] keys

### SCREENSHOTS:

<img width="600" height="600" alt="MeteorDodger" src="[https://github.com/user-attachments/assets/c9c16c52-0ad3-4d14-b2f4-e63ad740e40d](https://github.com/aniket-dev-hub/MeteorDodger/blob/main/assets/zine%20cover%20-%20MeteorDodger.png)" />


## How to run?
1. `git clone https://github.com/aniket-dev-hub/MeteorDodger.git`
2. Open Godot 4 (or newer version).
3. Click \*\*import\*\*, select `game.tscn` inside the folder.
4. Press \*\*F5\*\* to run the game.


## How it works
This game is built around three small Godot scripts. `player.gd` handles moving the cyan bar with `Input.get\_axis("ui\_left", "ui\_right")` and clamping `position.x` so it stays inside the viewport. `game.gd` runs a timer in `\_process(delta)` and spawns a new meteor scene every second at a random X position above the screen.

The hardest part to get working was the collision between the meteor `Area2D` and the player `Area2D`. At first meteors spawned but were invisible because I forgot `add\_child(m)` after `instantiate()`. I also hit a bug where I called `area.inGroup("player")` instead of Godot's built-in `area.is\_in\_group("player")`, which crashed the game on the first hit. Fixing the signal connection and group membership made the game restart properly when hit.

Next, I want to add a score counter, a lives system, and make meteors spawn faster over time to increase difficulty.


## Built with
* Godot 4 (GDScript)
* LibreScript (for assets)

## AI Use
I used AI as a summarizer or finder for going through gdscript guides and resources in short time. Rest of the work like writing, deciding the sequences and actions and also designing the assets were done entirely by me.

## ENJOY YOU GAMEPLAY - LET'S SEE HOW LONG YOU GO WITHOUT CRASHING ;)
