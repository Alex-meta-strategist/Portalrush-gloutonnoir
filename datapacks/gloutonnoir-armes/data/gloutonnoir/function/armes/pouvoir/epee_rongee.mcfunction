# Épée Rongée : elle digère un peu la cible, et c'est toi que ça nourrit.
effect give @s minecraft:regeneration 2 1 true
effect give @s minecraft:saturation 1 0 true
execute at @n[type=!minecraft:player,type=!minecraft:item_display,type=!minecraft:armor_stand,nbt={HurtTime:10s},distance=..8] run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ~ ~1 ~ .3 .5 .3 0.1 16 normal @a[distance=..64]
execute at @n[type=!minecraft:player,type=!minecraft:item_display,type=!minecraft:armor_stand,nbt={HurtTime:10s},distance=..8] run playsound minecraft:entity.generic.eat player @a[distance=..32] ~ ~ ~ 0.8 0.7
