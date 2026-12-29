# Collegoutte, animation « death », pose 8
scoreboard players set @s moteur.pose 19
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-1.06221f,-0.1403f],left_rotation:[-0.3007f,0f,0f,0.9537f],scale:[1.89f,0.6724f,1.293f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.061f,-1.10321f,-0.0165f],left_rotation:[0f,0f,0f,1f],scale:[1.89f,0.0755f,1.89f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-1.10341f,0.8415f],left_rotation:[0f,0f,0f,1f],scale:[0.9166f,0.0105f,0.782f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.431 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
