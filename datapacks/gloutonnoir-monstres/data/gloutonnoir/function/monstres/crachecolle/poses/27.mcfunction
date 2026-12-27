# Crachecolle, animation « crache », pose 13
scoreboard players set @s moteur.pose 28
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-0.53332f,1.018f],left_rotation:[0.0019f,0f,0f,1f],scale:[1.01f,1.01f,1.02f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1875f,-0.04652f,0.9737f],left_rotation:[0.2602f,0f,0f,0.9656f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1875f,-0.04652f,0.9737f],left_rotation:[0.2602f,0f,0f,0.9656f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0416f,-0.21092f,-0.133f],left_rotation:[0.0706f,-0.0043f,-0.0609f,0.9956f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
