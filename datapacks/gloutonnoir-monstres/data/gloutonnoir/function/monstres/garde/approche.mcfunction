# Un garde demande si une proie est assez proche pour le réveiller ou le retenir. Une ligne par monstre.
execute if entity @s[tag=gloutonnoir.monstres.racine.collegoutte] if entity @a[tag=moteur.proie,distance=..20] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=gloutonnoir.monstres.racine.digerouille] if entity @a[tag=moteur.proie,distance=..17] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=gloutonnoir.monstres.racine.crachecolle] if entity @a[tag=moteur.proie,distance=..25] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=gloutonnoir.monstres.racine.gluargantua] if entity @a[tag=moteur.proie,distance=..30] run scoreboard players set #proche moteur.var 1
