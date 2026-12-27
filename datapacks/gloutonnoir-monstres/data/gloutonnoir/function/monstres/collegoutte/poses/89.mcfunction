# Collegoutte, animation « walk », pose 8
scoreboard players set @s moteur.pose 90
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.81419f,-0.0009f],left_rotation:[-0.0014f,0f,0f,1f],scale:[1.17f,0.73f,1.17f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.44359f,-0.0374f],left_rotation:[-0.0297f,0f,0f,0.9996f],scale:[1.17f,0.7314f,1.1686f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.31469f,0.0114f],left_rotation:[0.2978f,0f,0f,0.9546f],scale:[1.17f,0.8734f,1.0266f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0378f,-0.90049f,0.0055f],left_rotation:[0.1217f,0f,0f,0.9926f],scale:[1.17f,0.7563f,1.1437f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.92399f,0.5332f],left_rotation:[-0.0014f,0f,0f,1f],scale:[1.17f,0.73f,1.17f],right_rotation:[0f,0f,0f,1f]}}
