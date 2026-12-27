# Un joueur a frappé : si l'arme a un pouvoir, il se déclenche (au plus une fois toutes les 9 ticks).
advancement revoke @s only gloutonnoir:armes/coup_porte
execute if score @s gloutonnoir.armes.pouvoir > #t gloutonnoir.armes.var run return 0
scoreboard players operation @s gloutonnoir.armes.pouvoir = #t gloutonnoir.armes.var
scoreboard players add @s gloutonnoir.armes.pouvoir 9
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"gloutonnoir:epee_rongee"}] run return run function gloutonnoir:armes/pouvoir/epee_rongee
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"gloutonnoir:grande_ventouse"}] run return run function gloutonnoir:armes/pouvoir/grande_ventouse
