# Au chargement : prépare les compteurs et lance la boucle.
scoreboard objectives add gloutonnoir.var dummy
scoreboard objectives add gloutonnoir.etat dummy
scoreboard objectives add gloutonnoir.absent dummy
execute unless score #peuplee gloutonnoir.var matches 1 run function gloutonnoir:habitants/tous_presents
schedule function gloutonnoir:habitants/boucle 2s replace
