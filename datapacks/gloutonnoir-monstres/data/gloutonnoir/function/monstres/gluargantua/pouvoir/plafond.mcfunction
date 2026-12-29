# Combien de Collegouttes peuvent être là en même temps : plus il y a de joueurs, plus il y en a.
scoreboard players set #cap moteur.var 3
execute as @a[distance=..48,gamemode=!spectator] run scoreboard players add #cap moteur.var 2
