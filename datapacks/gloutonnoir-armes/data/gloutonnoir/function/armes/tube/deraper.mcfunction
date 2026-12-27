# Un ennemi trop près dérape sur le lubrifiant.
effect give @s minecraft:slowness 3 5 true
effect give @s minecraft:weakness 3 1 true
execute at @s run particle minecraft:cloud ~ ~.2 ~ .3 .05 .3 0.05 8 normal @a[distance=..48]
