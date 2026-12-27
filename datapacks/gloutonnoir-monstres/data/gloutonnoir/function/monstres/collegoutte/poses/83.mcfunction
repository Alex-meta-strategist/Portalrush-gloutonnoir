# Collegoutte, animation « walk », pose 2
scoreboard players set @s moteur.pose 84
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.54826f,0.0515f],left_rotation:[0.0503f,0f,0f,0.9987f],scale:[0.92f,1.18f,0.92f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.01994f,0.0401f],left_rotation:[-0.2524f,0f,0f,0.9676f],scale:[0.92f,1.0945f,1.0055f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.17714f,-0.0831f],left_rotation:[-0.4007f,0f,0f,0.9162f],scale:[0.92f,1.0142f,1.0858f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0297f,-0.68766f,0.0423f],left_rotation:[0.1728f,0f,0f,0.985f],scale:[0.92f,1.1645f,0.9355f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.69756f,0.4583f],left_rotation:[0.0503f,0f,0f,0.9987f],scale:[0.92f,1.18f,0.92f],right_rotation:[0f,0f,0f,1f]}}
