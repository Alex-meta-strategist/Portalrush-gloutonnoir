# Digérouille, animation « death », pose 12
scoreboard players set @s moteur.pose 28
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6721f,-2.22882f,0.5697f],left_rotation:[0.0477f,-0.1511f,0.0701f,0.9849f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.479 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
