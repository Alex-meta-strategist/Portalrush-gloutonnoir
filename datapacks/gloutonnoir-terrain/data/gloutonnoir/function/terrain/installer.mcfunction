# Monte les bâtiments. À relancer pour réparer l'île : /function gloutonnoir:terrain/installer
# Pendant le montage, aucun habitant n'apparaît.
scoreboard players set #montage gloutonnoir.var 1
setworldspawn 42 234 1 90 0
tellraw @a {text:"Gloutonnoir : préparation...",color:"gold"}
function gloutonnoir:terrain/decor
