# Au chargement du monde ou après /reload.
scoreboard objectives add gloutonnoir.armes.var dummy
# clics droits avec la canne ou le tube (qui sont, pour le jeu, des carottes sur un bâton)
scoreboard objectives add gloutonnoir.armes.clic minecraft.used:minecraft.carrot_on_a_stick
# instant du prochain pouvoir possible, puis du prochain crachat ou de la prochaine pression sur le tube
scoreboard objectives add gloutonnoir.armes.pouvoir dummy
scoreboard objectives add gloutonnoir.armes.recharge dummy
# identité du lanceur d'une boule de colle
scoreboard objectives add gloutonnoir.armes.lanceur dummy
scoreboard players add #t gloutonnoir.armes.var 0
scoreboard players add #tirs gloutonnoir.armes.var 0
# les directions sont calculées avec un repère posé en 0 0 0 : ce tronçon doit rester chargé
forceload add -1 -1 0 0
