# Au chargement du monde ou après /reload.
scoreboard objectives add gloutonnoir.trou.var dummy
# temps passé dans le suc du lac
scoreboard objectives add gloutonnoir.trou.suc dummy
scoreboard players add #t gloutonnoir.trou.var 0
scoreboard players add #ouvert gloutonnoir.trou.var 0
gamerule minecraft:spawn_mobs false
schedule function gloutonnoir:trou/gargouillis 12s replace
execute if score #ouvert gloutonnoir.trou.var matches 1 run schedule function gloutonnoir:trou/goulot/fermer 10s replace
