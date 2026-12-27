# Gluargantua. Met à jour la barre en haut de l'écran.
scoreboard players operation #b moteur.var = @s moteur.vie
scoreboard players set #100 moteur.var 100
scoreboard players operation #b moteur.var /= #100 moteur.var
execute store result bossbar gloutonnoir:monstres/gluargantua value run scoreboard players get #b moteur.var
bossbar set gloutonnoir:monstres/gluargantua players @a[distance=..60]
