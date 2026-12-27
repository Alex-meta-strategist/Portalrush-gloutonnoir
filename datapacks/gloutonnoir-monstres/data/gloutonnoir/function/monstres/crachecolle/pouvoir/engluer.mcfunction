# Un joueur a de la colle plein les bottes. Celui qui a un tube de lubrifiant sur lui s'en moque.
execute if items entity @s container.* *[minecraft:custom_data~{arme:"gloutonnoir:tube_lubrifiant"}] run return run title @s actionbar {text:"La colle glisse sur toi",color:"aqua"}
effect give @s minecraft:slowness 3 2 true
title @s actionbar {text:"Tu es englué !",color:"dark_aqua"}
