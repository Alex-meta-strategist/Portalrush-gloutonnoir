# Une Collegoutte se forme ici.
function gloutonnoir:monstres/invoquer/collegoutte
tag @n[type=minecraft:item_display,tag=gloutonnoir.monstres.racine.collegoutte,tag=!gloutonnoir.monstres.renfort,distance=..6] add gloutonnoir.monstres.renfort
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ~ ~.4 ~ .8 .4 .8 0.2 50 normal @a[distance=..64]
