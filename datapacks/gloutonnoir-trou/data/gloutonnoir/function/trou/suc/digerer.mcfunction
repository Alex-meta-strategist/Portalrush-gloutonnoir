# Rien pendant trois secondes, puis un demi-coeur par seconde.
scoreboard players add @s gloutonnoir.trou.suc 2
execute if score @s gloutonnoir.trou.suc matches 2..5 run title @s actionbar {text:"Le suc commence à te digérer. Sors de l'eau !",color:"aqua"}
execute if score @s gloutonnoir.trou.suc matches ..7 run return 0
scoreboard players set @s gloutonnoir.trou.suc 6
function moteur:frapper {degats:0.5,magie:100,element:"sculk",par:""}
title @s actionbar {text:"Tu fonds !",color:"dark_aqua"}
playsound minecraft:block.lava.extinguish ambient @s ~ ~ ~ 0.5 1.6
particle minecraft:bubble_pop ~ ~.6 ~ .4 .4 .4 0.02 14 force @a[distance=..32]
