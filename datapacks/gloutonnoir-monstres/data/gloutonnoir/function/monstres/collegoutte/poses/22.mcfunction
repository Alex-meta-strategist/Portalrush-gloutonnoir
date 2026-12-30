# Collegoutte, animation « death », pose 12
scoreboard players set @s moteur.pose 23
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-1.09457f,-0.1448f],left_rotation:[-0.3007f,0f,0f,0.9537f],scale:[1.95f,0.6684f,1.3216f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0629f,-1.11627f,-0.017f],left_rotation:[0f,0f,0f,1f],scale:[1.95f,0.04f,1.95f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-1.11627f,0.8641f],left_rotation:[0f,0f,0f,1f],scale:[0.585f,0.004f,0.585f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.431 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
