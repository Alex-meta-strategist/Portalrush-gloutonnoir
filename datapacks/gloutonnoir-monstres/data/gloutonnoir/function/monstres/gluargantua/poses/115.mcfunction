# Gluargantua, animation « idle », pose 7
scoreboard players set @s moteur.pose 116
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{translation:[-0.1396f,-3.12353f,-0.0372f],left_rotation:[0.0095f,-0.0502f,0.037f,0.998f],scale:[0.995f,1.0148f,0.9852f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[0.25f,-2.80693f,-5.794f],left_rotation:[-0.001f,0f,0f,1f],scale:[0.9989f,1.0017f,0.9983f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.0548f,-2.20043f,1.0135f],left_rotation:[-0.0756f,0.0621f,0.0045f,0.9952f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
