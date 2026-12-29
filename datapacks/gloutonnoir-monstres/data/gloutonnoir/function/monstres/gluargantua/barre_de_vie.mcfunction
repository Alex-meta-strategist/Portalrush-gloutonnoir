# Gluargantua. Met à jour la barre en haut de l'écran.
scoreboard players operation #b moteur.var = @s moteur.vie
scoreboard players set #100 moteur.var 100
scoreboard players operation #b moteur.var /= #100 moteur.var
execute store result bossbar gloutonnoir:monstres/gluargantua value run scoreboard players get #b moteur.var
bossbar set gloutonnoir:monstres/gluargantua players @a[distance=..60]
# Un joueur pris dans la paroi revient dans l'arene, aupres de la chenille.
execute as @a[distance=..40,tag=!gloutonnoir.monstres.avale] at @s unless block ~ ~.2 ~ #moteur:traversable unless block ~ ~1.2 ~ #moteur:traversable at @n[tag=gloutonnoir.monstres.gluargantua] run tp @s ~ ~.3 ~
