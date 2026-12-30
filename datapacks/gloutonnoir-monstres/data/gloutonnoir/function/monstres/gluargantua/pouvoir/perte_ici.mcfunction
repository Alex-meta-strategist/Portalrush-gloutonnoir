# Exécutée par le corps du chef : une Collegoutte tombe à côté de lui, d'un côté au hasard.
function gloutonnoir:monstres/gluargantua/pouvoir/plafond
execute store result score #cote moteur.var run random value 0..5
execute if score #cote moteur.var matches 0 positioned ^3.6 ^ ^1 run return run function gloutonnoir:monstres/gluargantua/pouvoir/renfort_placer
execute if score #cote moteur.var matches 1 positioned ^-3.6 ^ ^1 run return run function gloutonnoir:monstres/gluargantua/pouvoir/renfort_placer
execute if score #cote moteur.var matches 2 positioned ^3.4 ^ ^-3 run return run function gloutonnoir:monstres/gluargantua/pouvoir/renfort_placer
execute if score #cote moteur.var matches 3 positioned ^-3.4 ^ ^-3 run return run function gloutonnoir:monstres/gluargantua/pouvoir/renfort_placer
execute if score #cote moteur.var matches 4 positioned ^0 ^ ^4.4 run return run function gloutonnoir:monstres/gluargantua/pouvoir/renfort_placer
execute if score #cote moteur.var matches 5 positioned ^0 ^ ^-5 run return run function gloutonnoir:monstres/gluargantua/pouvoir/renfort_placer
