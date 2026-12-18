# General Macros


## Dynamic Trinket

Use top (13) or bottom (14) trinket.
Useful to avoid having to change trinket binds with new trinkets.

```
#showtooltip
/use <13/14>
```


## Weave

This complex approach to multi-targeting can be quite simply achieved.
Useful for splitting white attacks and skills between two targets.
This can also enable applying on-hit effects to two targets simultaneously, e.g. rogue poisons.

```
/clearfocus
/focus [@target,harm,nodead]
/clearfocus [@focus,dead]
```

The focus is set when an enemy is targeted.
If there's no target, only the initial clearfocus runs.
When the target is dead, the focus is cleared.

The line `/clearfocus [@focus,dead]` can be added to any macro that should clear the focus.
Typically, spam attacks or finishers are ideal for this purpose.

The weave strategy can be completed with one or more focus attack macros using fallback syntax.
This macro detects if a focus is available to attack and does so if possible.
If there is no focus, attack normally according to the fallback clause `[]`.

```
#showtooltip
/cast [@focus,exist][] Sinister Strike
```

