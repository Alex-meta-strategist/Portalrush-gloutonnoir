# Gluargantua. Appelée tous les 4 ticks par le moteur, tant que le monstre est éveillé.
scoreboard players set #o moteur.var 0
execute on vehicle run scoreboard players set #o moteur.var 1
execute if score #o moteur.var matches 0 run return run function gloutonnoir:monstres/gluargantua/mourir
execute if score #q20 moteur.var matches 0..3 run function moteur:monstre/lire_vie
execute if score @s moteur.mort matches 1 run return 0
execute if score @s moteur.rouge matches 1 if score @s moteur.rouge_fin <= #t moteur.var run function moteur:monstre/palir
execute if score @s moteur.bruit <= #t moteur.var run function gloutonnoir:monstres/gluargantua/bruit
function gloutonnoir:monstres/gluargantua/barre_de_vie
# s'il rentre chez lui, il y retrouve toute sa vie : les seuils repartent du haut
execute if score @s moteur.rentre matches 1 run scoreboard players set @s gloutonnoir.monstres.palier 98000
execute if score @s moteur.rentre matches 0 if score @s moteur.vie <= @s gloutonnoir.monstres.palier run function gloutonnoir:monstres/gluargantua/pouvoir/perte
execute if score @s moteur.action matches 0 run function gloutonnoir:monstres/gluargantua/choisir
