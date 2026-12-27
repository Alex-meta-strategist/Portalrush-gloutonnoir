# Crachecolle, animation « idle », pose 10
scoreboard players set @s moteur.pose 62
scoreboard players add @s moteur.suite 8
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0f,-1.15368f,-0.1875f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0f,-1.29898f,-1.1438f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.0028f,-0.83978f,0.4067f],left_rotation:[0.0015f,-0.0452f,0f,0.999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.0064f,-0.69448f,-0.226f],left_rotation:[0.0696f,-0.0052f,-0.0748f,0.9948f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
