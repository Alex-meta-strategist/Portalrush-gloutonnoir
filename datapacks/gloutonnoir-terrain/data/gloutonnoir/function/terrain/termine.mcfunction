# Ce tronçon doit rester chargé : le moteur s'en sert pour ses calculs.
forceload add -1 -1 0 0
execute unless score #installe gloutonnoir.var matches 1 run execute as @a run function gloutonnoir:depart
# la première fois, les coffres sont posés et remplis
execute unless score #installe gloutonnoir.var matches 1 run function gloutonnoir:butin/reinitialiser
scoreboard players set #installe gloutonnoir.var 1
scoreboard players set #montage gloutonnoir.var 0
tellraw @a {text:"Gloutonnoir est prête.",color:"green"}
