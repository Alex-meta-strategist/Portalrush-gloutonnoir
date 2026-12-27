# Quand elle tombe, ses morceaux fondent avec elle, et celui qu'elle avait avalé est libre (appelée par #moteur:mort).
execute unless entity @s[tag=gloutonnoir.monstres.racine.gluargantua] run return 0
execute as @e[type=minecraft:item_display,tag=gloutonnoir.monstres.siege] run function gloutonnoir:monstres/gluargantua/pouvoir/liberer
execute as @e[type=minecraft:item_display,tag=gloutonnoir.monstres.renfort,scores={moteur.mort=0},distance=..80] on vehicle run kill @s
