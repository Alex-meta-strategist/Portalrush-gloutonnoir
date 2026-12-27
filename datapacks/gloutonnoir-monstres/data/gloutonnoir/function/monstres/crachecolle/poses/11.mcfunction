# Crachecolle, animation « claque », pose 11
scoreboard players set @s moteur.pose 12
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.45428f,0.5782f],left_rotation:[0.0045f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.52378f,1.0159f],left_rotation:[0.0045f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.1875f,-0.00088f,0.8379f],left_rotation:[0.3055f,0f,0f,0.9522f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.1875f,-0.00088f,0.8379f],left_rotation:[0.3055f,0f,0f,0.9522f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.0417f,-0.21048f,-0.134f],left_rotation:[0.0696f,-0.0043f,-0.0609f,0.9957f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
