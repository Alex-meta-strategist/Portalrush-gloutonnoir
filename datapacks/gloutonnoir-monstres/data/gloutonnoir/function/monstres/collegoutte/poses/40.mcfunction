# Collegoutte, animation « pounce_air », pose 1
scoreboard players set @s moteur.pose 41
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.45769f,-0.0674f],left_rotation:[-0.061f,0f,0f,0.9981f],scale:[0.8867f,1.2733f,0.8867f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.15981f,-0.1949f],left_rotation:[-0.2474f,0f,0f,0.9689f],scale:[0.8867f,1.2207f,0.9393f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.38551f,-0.2694f],left_rotation:[-0.0813f,0f,0f,0.9967f],scale:[0.8867f,1.2727f,0.8873f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0286f,-0.54159f,-0.0649f],left_rotation:[-0.061f,0f,0f,0.9981f],scale:[0.8867f,1.2733f,0.8867f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.56769f,0.3548f],left_rotation:[-0.061f,0f,0f,0.9981f],scale:[0.947f,1.3599f,0.947f],right_rotation:[0f,0f,0f,1f]}}
