# RhythmHeavenGodot
A fangame project to recreate various Rhythm Heaven minigames from across the series in Godot Game Engine.
Thanks to chrislo27 for maintaining the [RHRE-database](https://github.com/chrislo27/RHRE-database/tree/master) which is the source of most sound effects.

## Explanation
Minigames have a set song and `Chart` script as well as additional parameters that tell the game how to run it. 

Charts are written in GDScript. They are scripts because it gives maximum control and the other option of making a full charting GUI and system is too hard.
It loads a particular `GameEngine`. They have the `setup` and `run` functions.
The run function calls the functions of game engines that handle cues and rests between for a certain amount of beats.

A game engine is a scene inheriting from the base `GameEngine` class that takes care of visuals, sound, cues and inputs based off of a minigame from Rhythm Heaven. (e.g. Fruit Flex)

A node known as the `Metronome` uses BPM and timestamps to calculate which beat the song is up to. The timing unit primarily used is ticks. There are 48 ticks in one beat.
Any object or system that uses rhythm also base themselves off of the timing calculated by the metronome, including game engines.

There is a simple input system, usable by game engines with the help of the `InputTracker` node. 
Game engines create a new object that represents an input the player is supposed to make in the future (a `Cue`) and links certain functions to it that the input tracker will call when the player makes an input.
(The game engine is supposed to tell the input tracker when buttons are pressed. It doesn't check for itself)
In most cases, a function will be needed for when the player presses the required button within the timing window, and when the timing window passes without the player pressing it. These functions should play animations and sounds.
Notably, there are more options provided by cues than what was just mentioned above and even then game engines can have custom logic for defining inputs, but most cases should still be covered.
(A+B inputs in a lot of Fever games aren't covered by this and are handled by game engines because they are a whole other thing)

Every minigame has a set HUD scene that inherits from a template one, which is meant to show the "Go for a Perfect!" mechanic (and skill star if it's Megamix's).
However, each entry in the Rhythm Heaven series shows this in different ways, hence why different scenes are used per minigame rather than having one HUD scene cover everything.
One HUD scene represents one console.

Everything occurs in one scene specifically for running minigames, known as the `GameRoot` which is a parent to the objects mentioned above. (Although this node also has a parent which the pause menu is a child to)

## Game engine codenames
### `ctr` (Megamix, 3DS)
Screen size: ???

### `rvl` (Fever, Wii)
Screen size: 834x456px
- I THINK this is the screen size, this is the size of every screenshot that Dolphin takes at "native resolution"
- (but also fever is apparently at 480p which wikipedia says a different screen size for..)

### `ntr` (Gold, DS)
Screen size: 192x256px

### `xci` (Groove, Switch)
Screen size: 1920x1080px
