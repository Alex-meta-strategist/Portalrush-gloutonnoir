# Un joueur a fait un clic droit avec la canne ou le tube.
scoreboard players set @s gloutonnoir.armes.clic 0
execute if score @s gloutonnoir.armes.recharge > #t gloutonnoir.armes.var run return 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"gloutonnoir:canne_a_colle"}] run return run function gloutonnoir:armes/canne/lancer
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"gloutonnoir:tube_lubrifiant"}] run return run function gloutonnoir:armes/tube/presser
