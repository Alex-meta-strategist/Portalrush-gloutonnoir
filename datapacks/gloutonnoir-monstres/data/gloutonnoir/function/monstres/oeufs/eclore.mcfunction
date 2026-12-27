execute if entity @s[tag=gloutonnoir.monstres.oeuf.collegoutte] run function gloutonnoir:monstres/invoquer/collegoutte
execute if entity @s[tag=gloutonnoir.monstres.oeuf.digerouille] run function gloutonnoir:monstres/invoquer/digerouille
execute if entity @s[tag=gloutonnoir.monstres.oeuf.crachecolle] run function gloutonnoir:monstres/invoquer/crachecolle
execute if entity @s[tag=gloutonnoir.monstres.oeuf.gluargantua] run function gloutonnoir:monstres/invoquer/gluargantua
tag @s remove gloutonnoir.monstres.oeuf
tp @s ~ -400 ~
kill @s
