# RhythmHeavenGodot
A fangame project to recreate various Rhythm Heaven minigames from across the series in Godot Game Engine.
Thanks to chrislo27 for maintaining the [RHRE-database](https://github.com/chrislo27/RHRE-database/tree/master) which is the source of most sound effects.

## Explanation
Minigames have a set song and chart script as well as additional parameters that tell the game how to run it. The chart loads a particular game engine. 
An object known as the `Metronome` uses BPM to calculate which beat the song is up to.
Many other objects and systems also base themselves off of the timing calculated by the metronome, including game engines.
There is a simple input system, usable with the `InputTracker` object.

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
