# Collegoutte, animation « walk », pose 4
scoreboard players set @s moteur.pose 86
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.33864f,-0.0081f],left_rotation:[-0.0092f,0f,0f,1f],scale:[1f,1.01f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.20496f,-0.019f],left_rotation:[-0.0713f,0f,0f,0.9975f],scale:[0.99f,1.0289f,0.9911f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.38706f,-0.0972f],left_rotation:[-0.2264f,0f,0f,0.974f],scale:[0.99f,1.0215f,0.9985f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0319f,-0.33214f,-0.0126f],left_rotation:[-0.1102f,0f,0f,0.9939f],scale:[0.99f,1.0277f,0.9923f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.45334f,0.4504f],left_rotation:[-0.0092f,0f,0f,1f],scale:[1f,1.01f,1f],right_rotation:[0f,0f,0f,1f]}}
