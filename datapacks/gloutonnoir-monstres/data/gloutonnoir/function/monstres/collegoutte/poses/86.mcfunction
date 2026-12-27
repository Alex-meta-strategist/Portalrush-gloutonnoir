# Collegoutte, animation « walk », pose 5
scoreboard players set @s moteur.pose 87
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.17697f,0.0044f],left_rotation:[0.2332f,0f,0f,0.9724f],scale:[1f,1.0078f,1.0022f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.36817f,0.0479f],left_rotation:[0.107f,0f,0f,0.9943f],scale:[1f,1.0095f,1.0005f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0323f,-0.33733f,-0.0356f],left_rotation:[-0.1827f,0f,0f,0.9832f],scale:[1f,1.0088f,1.0012f],right_rotation:[0f,0f,0f,1f]}}
