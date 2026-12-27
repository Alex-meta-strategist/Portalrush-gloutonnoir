# Un habitant trop loin des joueurs est retiré : il réapparaîtra à son poste (appelé par #gardes:libere).
execute unless entity @s[tag=gloutonnoir.habitant] run return 0
execute store result storage gloutonnoir:tmp n int 1 run scoreboard players get @s gardes.poste
data modify storage gloutonnoir:tmp etat set value 0
function gloutonnoir:habitants/noter with storage gloutonnoir:tmp
