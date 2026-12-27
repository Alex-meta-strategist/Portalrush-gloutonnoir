# Tube de Lubrifiant. Près du Goulot, il l'ouvre. Ailleurs, il graisse les bottes. Il ne se vide jamais.
scoreboard players operation @s gloutonnoir.armes.recharge = #t gloutonnoir.armes.var
scoreboard players add @s gloutonnoir.armes.recharge 40
playsound minecraft:item.bottle.empty player @a[distance=..32] ~ ~ ~ 1.4 0.6
playsound minecraft:entity.slime.squish_small player @a[distance=..32] ~ ~ ~ 1.4 1.4
execute anchored eyes run particle minecraft:falling_water ^ ^-.3 ^.8 .1 .1 .1 0 10 force @a[distance=..48]
execute if entity @s[x=0.5,y=27,z=0.5,distance=..8] run return run function gloutonnoir:trou/goulot/graisser
execute if score @s gloutonnoir.armes.pouvoir > #t gloutonnoir.armes.var run return 0
scoreboard players operation @s gloutonnoir.armes.pouvoir = #t gloutonnoir.armes.var
scoreboard players add @s gloutonnoir.armes.pouvoir 160
effect clear @s minecraft:slowness
effect give @s minecraft:speed 8 2 true
effect give @s minecraft:jump_boost 8 1 true
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ~ ~.2 ~ .5 .1 .5 0.1 30 normal @a[distance=..48]
execute as @e[type=#gloutonnoir:armes/ennemis,distance=..4] run function gloutonnoir:armes/tube/deraper
title @s actionbar {text:"Ça glisse !",color:"yellow"}
