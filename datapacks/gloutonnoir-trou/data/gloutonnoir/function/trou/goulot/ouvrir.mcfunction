# Le bouchon cède. Il se refermera tout seul : chacun son tube.
fill -2 25 -2 1 26 1 minecraft:air replace minecraft:light_blue_concrete
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} 0.5 26.5 0.5 1 .6 1 0.4 160 force @a[distance=..64]
playsound minecraft:entity.generic.explode block @a[x=0.5,y=27,z=0.5,distance=..48] 0.5 27 0.5 1 1.6
playsound minecraft:item.bottle.fill block @a[x=0.5,y=27,z=0.5,distance=..48] 0.5 27 0.5 2 0.5
schedule function gloutonnoir:trou/goulot/fermer 20s replace
