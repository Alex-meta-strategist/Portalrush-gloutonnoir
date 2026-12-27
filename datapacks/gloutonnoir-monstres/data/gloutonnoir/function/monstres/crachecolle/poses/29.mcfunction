# Crachecolle, animation « crache », pose 15
scoreboard players set @s moteur.pose 30
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-1.154f,-0.1875f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-1.2993f,-1.1438f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.84f,0.4062f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.465f,0.5625f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.5212f,0.65f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
