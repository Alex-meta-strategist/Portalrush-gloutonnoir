# À chaque tick : œufs qui viennent d'être posés, puis les pouvoirs en cours.
execute as @e[type=minecraft:wolf,tag=gloutonnoir.monstres.oeuf] at @s run function gloutonnoir:monstres/oeufs/eclore
execute if score #crachat moteur.var >= #t moteur.var as @e[type=minecraft:snowball,tag=gloutonnoir.monstres.crachat] at @s run function gloutonnoir:monstres/crachecolle/pouvoir/crachat_vol
execute if score #avale moteur.var >= #t moteur.var as @e[type=minecraft:item_display,tag=gloutonnoir.monstres.siege] run function gloutonnoir:monstres/gluargantua/pouvoir/traverser
execute if score #q moteur.var matches 0 as @e[type=minecraft:item_display,tag=gloutonnoir.monstres.racine.gluargantua,scores={moteur.mort=1}] at @s run function gloutonnoir:monstres/gluargantua/pouvoir/fondre
