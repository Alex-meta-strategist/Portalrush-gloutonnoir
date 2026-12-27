# Gluargantua. Elle aspire : un vent de bave file vers sa gueule. C'est le moment de se sauver sur le côté.
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^0 ^1.4 ^7 .5 .5 .5 0 8 normal @a[distance=..64]
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^0.8 ^1.2 ^5.6 .5 .5 .5 0 8 normal @a[distance=..64]
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^-0.8 ^1.6 ^5.6 .5 .5 .5 0 8 normal @a[distance=..64]
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^0 ^1.8 ^4.4 .5 .5 .5 0 8 normal @a[distance=..64]
playsound minecraft:entity.breeze.inhale hostile @a[distance=..48] ~ ~ ~ 1.8 0.5
execute positioned ^ ^1 ^5 as @a[tag=moteur.proie,distance=..4] run effect give @s minecraft:slowness 1 1 true
