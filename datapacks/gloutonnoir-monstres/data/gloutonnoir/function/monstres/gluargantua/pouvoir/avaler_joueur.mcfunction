# Exécutée par le joueur avalé. Il monte dans un siège invisible qui traverse la chenille, anneau après anneau.
function moteur:frapper {degats:1.4,magie:50,element:"sculk",par:"@n[tag=gloutonnoir.monstres.gluargantua,distance=..16]"}
tag @s add gloutonnoir.monstres.avale
summon minecraft:item_display ~ ~ ~ {Tags:["gloutonnoir.monstres.siege"],teleport_duration:6}
scoreboard players operation @n[type=minecraft:item_display,tag=gloutonnoir.monstres.siege] gloutonnoir.monstres.fin = #t moteur.var
scoreboard players operation #avale moteur.var = #t moteur.var
scoreboard players add #avale moteur.var 60
ride @s mount @n[type=minecraft:item_display,tag=gloutonnoir.monstres.siege]
title @s times 5 40 10
title @s subtitle {text:"Frappe-la de l'intérieur",color:"gray"}
title @s title {text:"Avalé !",color:"aqua"}
playsound minecraft:entity.generic.drink hostile @a[distance=..48] ~ ~ ~ 2 0.5
