# Il vient de perdre 20 points de vie : un morceau se détache. Un gros coup en détache plusieurs.
scoreboard players remove @s gloutonnoir.monstres.palier 2000
execute on vehicle at @s rotated ~ 0 run function gloutonnoir:monstres/gluargantua/pouvoir/perte_ici
execute if score @s moteur.vie matches 1.. if score @s moteur.vie <= @s gloutonnoir.monstres.palier run function gloutonnoir:monstres/gluargantua/pouvoir/perte
