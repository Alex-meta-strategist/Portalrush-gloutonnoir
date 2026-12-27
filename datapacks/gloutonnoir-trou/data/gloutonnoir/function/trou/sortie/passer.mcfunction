# Un joueur traverse l'anneau de la Sortie. L'île suivante peut s'inscrire dans l'étiquette #gloutonnoir:niveau_suivant :
# sa fonction emmène le joueur (@s) et met #suite gloutonnoir.trou.var à 1.
title @s times 10 70 20
title @s subtitle {text:"Tu es passé. Personne n'avait réussi avant toi.",color:"gray"}
title @s title {text:"Niveau suivant",color:"gold"}
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
tag @s add gloutonnoir.trou.passe
scoreboard players set #suite gloutonnoir.trou.var 0
function #gloutonnoir:niveau_suivant
execute if score #suite gloutonnoir.trou.var matches 0 run function gloutonnoir:trou/sortie/pas_encore
