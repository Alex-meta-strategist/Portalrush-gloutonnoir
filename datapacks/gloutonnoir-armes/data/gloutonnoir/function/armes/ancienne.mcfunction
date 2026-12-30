# Une arme ramassée avant l'arrivée des affinités : elle reçoit ses points, et sa chance de bonus (appelé par #affinites:ancienne_arme).
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"gloutonnoir:epee_rongee"}] run return run function affinites:bonus/ancienne {arme:"gloutonnoir:armes/epee_rongee",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"gloutonnoir:canne_a_colle"}] run return run function affinites:bonus/ancienne {arme:"gloutonnoir:armes/canne_a_colle",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"gloutonnoir:grande_ventouse"}] run return run function affinites:bonus/ancienne {arme:"gloutonnoir:armes/grande_ventouse",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"gloutonnoir:tube_lubrifiant"}] run return run function affinites:bonus/ancienne {arme:"gloutonnoir:armes/tube_lubrifiant",niveau:1}
