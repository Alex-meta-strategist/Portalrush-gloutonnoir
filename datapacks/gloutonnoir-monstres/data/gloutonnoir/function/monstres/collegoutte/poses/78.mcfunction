# Collegoutte, animation « spawn », pose 7
scoreboard players set @s moteur.pose 79
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.68301f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1.03f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.19061f,-0.0743f],left_rotation:[-0.3007f,0f,0f,0.9537f],scale:[1f,1.0201f,1.0099f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.02331f,-0.0856f],left_rotation:[0.2334f,0f,0f,0.9724f],scale:[1f,1.0238f,1.0062f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0323f,-0.75061f,-0.0087f],left_rotation:[0f,0f,0f,1f],scale:[1f,1.03f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.80861f,0.4562f],left_rotation:[0f,0f,0f,1f],scale:[1f,1.03f,1f],right_rotation:[0f,0f,0f,1f]}}
