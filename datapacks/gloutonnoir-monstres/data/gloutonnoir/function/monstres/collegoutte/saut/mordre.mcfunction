# Collegoutte. Morsure en vol.
tag @s add moteur.frappeur
execute positioned ^ ^.6 ^.9 as @e[type=#moteur:cibles,distance=..1.8] run function moteur:frapper {degats:1.9,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
effect give @a[tag=moteur.proie,distance=..2.2] minecraft:slowness 2 1 true
playsound minecraft:entity.slime.attack hostile @a[distance=..48] ~ ~ ~ 1.2 0.8
