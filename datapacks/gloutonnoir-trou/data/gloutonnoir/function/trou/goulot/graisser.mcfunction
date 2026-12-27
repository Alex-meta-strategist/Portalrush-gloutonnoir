# Un joueur presse le tube près du Goulot.
execute if entity @e[type=minecraft:item_display,tag=gloutonnoir.monstres.racine.gluargantua,scores={moteur.mort=0},x=0.5,y=30,z=0.5,distance=..40] run return run title @s actionbar {text:"Gluargantua est encore assise dessus",color:"red"}
execute if score #ouvert gloutonnoir.trou.var matches 1 run return 0
scoreboard players set #ouvert gloutonnoir.trou.var 1
title @a[x=0.5,y=27,z=0.5,distance=..30] times 5 40 15
title @a[x=0.5,y=27,z=0.5,distance=..30] subtitle {text:"Pour la première fois en 212 ans",color:"gray"}
title @a[x=0.5,y=27,z=0.5,distance=..30] title {text:"Ça glisse !",color:"yellow"}
playsound minecraft:entity.slime.squish block @a[x=0.5,y=27,z=0.5,distance=..48] 0.5 27 0.5 2 0.4
particle minecraft:falling_water 0.5 27.6 0.5 1 .2 1 0 60 force @a[distance=..64]
schedule function gloutonnoir:trou/goulot/ouvrir 30t replace
