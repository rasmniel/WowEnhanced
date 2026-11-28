# TODO

Ideas and missing features.


## Macro features

To explore.

- SendChatMessage(message, "SAY")
- UIErrorFrame:AddMessage(message)
- UIErrorFrame:AddMessage("")
- /castrandom for mounting


## Sound  IDs

`/run PlaySound(id)`

WTF: https://github.com/Gethe/wow-ui-source/blob/9.0.5/AddOns/Blizzard_TalkingHeadUI/Blizzard_TalkingHeadUI.lua#L199

https://www.curseforge.com/wow/addons/sound-id-finder
https://warcraft.wiki.gg/wiki/API:PlaySound
https://www.wowhead.com/sounds
SoundKitConstants.lua

Addon for finding sounds: Leatrix Sounds


## Overlapping input optimization

How can we save buttons by layering buttons with a combat modifier for skills that are exclusively combat or non-combat skills (openers don't count)?

- Mount in combat?
- Food in combat?
- Eviscerate/finisher out of combat? Looking glass?


## Override showtooltip logic

This supposedly should return the Fireball spell for the tooltip.
```lua
#showtooltip
/run SetMacroSpell(GetRunningMacro(), "Fireball")
```


## Console

Test console command output.

```lua
/run print(C_Console.GetAllCommands())
```

To extract the UI source from the game, open the game console and execute the following in the character screen.
This may be a moot point after the inclusion of the wow-ui-source reference.
```
ExportInterfaceFiles code
```


## Macro backup

Consider backup with git.
Macro location:
```
/path/to/World of Warcraft/_forever_/WTF/Account/<account-id>/<realm>/<character>/macros-cache.txt
```


## Frame debugging

`/fstack` or `/framestack`
