# Attend que chaque coffre soit chargé, puis le remplace par un coffre neuf.
execute unless loaded 34 235 19 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded -40 233 -7 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded -26 216 10 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded 27 194 1 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded -29 172 2 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded 28 150 7 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded -39 126 20 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded 39 99 -20 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded 29 99 29 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded -9 99 41 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded -43 99 -20 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded -43 86 -31 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded 0 63 -49 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded 42 34 -6 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded 8 27 26 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded -27 27 -5 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded 17 27 -20 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded 6 9 2 run return run schedule function gloutonnoir:butin/remplir 20t replace
execute unless loaded -7 9 2 run return run schedule function gloutonnoir:butin/remplir 20t replace
data merge block 34 235 19 {Items:[]}
setblock 34 235 19 minecraft:air
setblock 34 235 19 minecraft:chest[facing=east]{LootTable:"gloutonnoir:coffres/guichet"}
data merge block -40 233 -7 {Items:[]}
setblock -40 233 -7 minecraft:air
setblock -40 233 -7 minecraft:chest[facing=east]{LootTable:"gloutonnoir:coffres/guichet"}
data merge block -26 216 10 {Items:[]}
setblock -26 216 10 minecraft:air
setblock -26 216 10 minecraft:chest[facing=east]{LootTable:"gloutonnoir:coffres/coinces"}
data merge block 27 194 1 {Items:[]}
setblock 27 194 1 minecraft:air
setblock 27 194 1 minecraft:chest[facing=west]{LootTable:"gloutonnoir:coffres/coinces"}
data merge block -29 172 2 {Items:[]}
setblock -29 172 2 minecraft:air
setblock -29 172 2 minecraft:chest[facing=east]{LootTable:"gloutonnoir:coffres/gosier"}
data merge block 28 150 7 {Items:[]}
setblock 28 150 7 minecraft:air
setblock 28 150 7 minecraft:chest[facing=west]{LootTable:"gloutonnoir:coffres/gosier"}
data merge block -39 126 20 {Items:[]}
setblock -39 126 20 minecraft:air
setblock -39 126 20 minecraft:chest[facing=east]{LootTable:"gloutonnoir:coffres/coinces"}
data merge block 39 99 -20 {Items:[]}
setblock 39 99 -20 minecraft:air
setblock 39 99 -20 minecraft:chest[facing=west]{LootTable:"gloutonnoir:coffres/panse"}
data merge block 29 99 29 {Items:[]}
setblock 29 99 29 minecraft:air
setblock 29 99 29 minecraft:chest[facing=north]{LootTable:"gloutonnoir:coffres/panse"}
data merge block -9 99 41 {Items:[]}
setblock -9 99 41 minecraft:air
setblock -9 99 41 minecraft:chest[facing=north]{LootTable:"gloutonnoir:coffres/panse"}
data merge block -43 99 -20 {Items:[]}
setblock -43 99 -20 minecraft:air
setblock -43 99 -20 minecraft:chest[facing=east]{LootTable:"gloutonnoir:coffres/panse"}
data merge block -43 86 -31 {Items:[]}
setblock -43 86 -31 minecraft:air
setblock -43 86 -31 minecraft:chest[facing=north]{LootTable:"gloutonnoir:coffres/boyaux"}
data merge block 0 63 -49 {Items:[]}
setblock 0 63 -49 minecraft:air
setblock 0 63 -49 minecraft:chest[facing=north]{LootTable:"gloutonnoir:coffres/boyaux"}
data merge block 42 34 -6 {Items:[]}
setblock 42 34 -6 minecraft:air
setblock 42 34 -6 minecraft:chest[facing=west]{LootTable:"gloutonnoir:coffres/boyaux"}
data merge block 8 27 26 {Items:[]}
setblock 8 27 26 minecraft:air
setblock 8 27 26 minecraft:chest[facing=north]{LootTable:"gloutonnoir:coffres/fond"}
data merge block -27 27 -5 {Items:[]}
setblock -27 27 -5 minecraft:air
setblock -27 27 -5 minecraft:chest[facing=east]{LootTable:"gloutonnoir:coffres/fond"}
data merge block 17 27 -20 {Items:[]}
setblock 17 27 -20 minecraft:air
setblock 17 27 -20 minecraft:chest[facing=south]{LootTable:"gloutonnoir:coffres/fond"}
data merge block 6 9 2 {Items:[]}
setblock 6 9 2 minecraft:air
setblock 6 9 2 minecraft:chest[facing=west]{LootTable:"gloutonnoir:coffres/sortie"}
data merge block -7 9 2 {Items:[]}
setblock -7 9 2 minecraft:air
setblock -7 9 2 minecraft:chest[facing=east]{LootTable:"gloutonnoir:coffres/sortie"}
forceload remove 34 19
forceload remove -40 -7
forceload remove -26 10
forceload remove 27 1
forceload remove -29 2
forceload remove 28 7
forceload remove -39 20
forceload remove 39 -20
forceload remove 29 29
forceload remove -9 41
forceload remove -43 -20
forceload remove -43 -31
forceload remove 0 -49
forceload remove 42 -6
forceload remove 8 26
forceload remove -27 -5
forceload remove 17 -20
forceload remove 6 2
forceload remove -7 2
# Ces deux tronçons doivent rester chargés : le moteur s'en sert pour ses calculs.
forceload add -1 -1 0 0
tellraw @a {text:"Les coffres sont de nouveau pleins.",color:"green"}
