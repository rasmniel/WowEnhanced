# Rogue Macros

## Pick Pocket

Easy and convenient Pick Pocket with targeting.
Automatically picks the next target, similar to using `tab` replacing the need for manual targeting.
Useful when pick pocketing many mobs back-to-back.
```
#showtooltip
/targetenemy
/cast Pick Pocket
```

Sap and Pick Pocket at the same time. Never sap a target without emptying their pockets.
Automatically picks the nearest target to avoid untargeted or mistargeted saps.
NOTE: Pick Pocket requires standing still and has only 5 yards range vs Sap with 10 yards.
```
#showtooltip
/targetnearest
/cast Sap
/cast Pick Pocket
```


## Poison

Apply poison to main-hand weapon (16) or off-hand weapon (17)
```
#showtooltip
/use Instant Poison V
/use <16/17>
```


## Riposte

Riposte can be combined with Sinister Strike to always cast when possible.
There are really no cases in which to prefer Sinister Strike over Riposte when available.
This macro enforces that preference absolutely, disabling Sinister Strike when Riposte is available.
```
#showtooltip
/cast Riposte
/cast Sinister Strike
```


## Bootleg Ambush

Equip a dagger, then Ambush and equip a non-dagger.
Useful for casting Ambush when not usually carrying a dagger.
Tap once to equip dagger. Tap again to perform the bootleg Ambush and re-equip the non-dagger.
NOTE: This macro will always re-equip non-dagger, even if not Ambush did not cast for whatever reason.
```
#showtooltip Ambush
/equipslot 16 <Dagger>
/cast Ambush
/equipslot 16 <Non-Dagger>
```


## Cooldowns

Cast Blade Flurry followed by Adrenaline Rush.
Useful for spamming CDs.
Can be mixed with cooldowns without GCD such as Blood Fury.
NOTE: Prefer to order CDs from lowest to highest cooldown.
Upon reset, earlier CDs in the sequence will block later, unused CDs.
```
#showtooltip
/castsequence reset=2 Blade Flurry, Adrenaline Rush
/cast Blood Fury
```

