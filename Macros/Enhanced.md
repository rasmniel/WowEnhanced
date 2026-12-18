# Enhanced Macros

## Camera

Set camera zoom outright.
Wow does not support this feature natively.
```
/setzoom 10
```


## Toggle

Toggle atmospheric sounds between two values.
Useful for when listening to music in the background.
The numeric arguments are optional. The default range is 0 to 0.3.
```
/togglemusic 0 0.3
/toggleamb 0 0.3
```

Toggle sound effects between two values.
Useful for controlling the sound of the fishing bobber when fishing.
The numeric arguments are optional. The default range is 0.2 to 1.
```
/togglesfx 0.2 1
```


## Combat Timer

Start a timer if combat is active or as soon as it starts.
Useful for timing a single encounter to evaluate combat efficiency.
The command takes a label argument, which will show a raid warning and elapsed time when combat ends.
```
#showtooltip
/cast Mortal Strike
/startcombat Melee
```


## Poisons

Craft and apply poison with a single button.
This requires either having the materials in the inventory or the having the "Reagent Economy" legacy talent.
The approach is an extension of the [default poison application approach](./Rogue.md#Poison).
```
#showtooltip
/use Instant Poison V
/use <16/17>
/craftpoison Instant Poison V
```
The intended approach is using a macro for each poison for each weapon.
E.g. off-hand instant, main hand instant, off-hand crippling, main hand crippling, etc.

