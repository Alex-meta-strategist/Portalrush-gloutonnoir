# Digérouille, animation « death », pose 20
scoreboard players set @s moteur.pose 36
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.002f,-2.16794f,0.2315f],left_rotation:[0.6012f,-0.0263f,-0.0348f,0.7979f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.1795f,-2.02244f,0.6691f],left_rotation:[0.6796f,-0.0596f,-0.0498f,0.7294f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.1707f,-2.13184f,0.0355f],left_rotation:[0.8571f,-0.0402f,-0.012f,0.5134f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0219f,-2.44174f,0.0892f],left_rotation:[0.6012f,-0.0263f,-0.0348f,0.7979f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.479 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
