# Crachecolle, animation « claque », pose 13
scoreboard players set @s moteur.pose 14
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.46516f,0.5625f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.52766f,0.9906f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.1875f,0.03124f,0.7232f],left_rotation:[0.1299f,0f,0f,0.9915f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.1875f,0.03124f,0.7232f],left_rotation:[0.1299f,0f,0f,0.9915f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0052f,-0.69506f,-0.226f],left_rotation:[0.0696f,-0.0043f,-0.0609f,0.9957f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
