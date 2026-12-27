# On peut sauter dans le trou : au-dessus du lac, une chute ne fait pas mal. Le trou avale, il ne mâche pas.
tag @a remove gloutonnoir.trou.dessus
execute as @a[x=-32,y=97,z=-32,dx=64,dy=62,dz=64] at @s positioned 0.0 ~ 0.0 if entity @s[distance=..31.5] run tag @s add gloutonnoir.trou.dessus
execute as @a[tag=gloutonnoir.trou.dessus,tag=!gloutonnoir.trou.protege] run function gloutonnoir:trou/chute/proteger
execute as @a[tag=gloutonnoir.trou.protege,tag=!gloutonnoir.trou.dessus] run function gloutonnoir:trou/chute/finir
