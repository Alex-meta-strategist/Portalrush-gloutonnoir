# Grande Ventouse : schloup. Les voisins de la cible sont tirés vers elle.
tag @n[type=!minecraft:player,type=!minecraft:item_display,type=!minecraft:armor_stand,nbt={HurtTime:10s},distance=..8] add gloutonnoir.armes.source
execute at @n[tag=gloutonnoir.armes.source,distance=..8] run function gloutonnoir:armes/pouvoir/grande_ventouse/aspirer
tag @e[tag=gloutonnoir.armes.source,distance=..12] remove gloutonnoir.armes.source
