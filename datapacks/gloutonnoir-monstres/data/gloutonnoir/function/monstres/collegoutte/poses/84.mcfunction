# Collegoutte, animation « walk », pose 3
scoreboard players set @s moteur.pose 85
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.35965f,0.0302f],left_rotation:[0.0305f,0f,0f,0.9995f],scale:[0.934f,1.142f,0.934f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.18955f,-0.0058f],left_rotation:[-0.2715f,0f,0f,0.9624f],scale:[0.934f,1.0736f,1.0024f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.33725f,-0.1376f],left_rotation:[-0.4187f,0f,0f,0.9081f],scale:[0.934f,1.0093f,1.0667f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0301f,-0.43265f,0.0177f],left_rotation:[0.0317f,0f,0f,0.9995f],scale:[0.934f,1.142f,0.934f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.47465f,0.4501f],left_rotation:[0.0305f,0f,0f,0.9995f],scale:[0.934f,1.142f,0.934f],right_rotation:[0f,0f,0f,1f]}}
