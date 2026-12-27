# Collegoutte, animation « run », pose 2
scoreboard players set @s moteur.pose 67
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.22443f,0.0566f],left_rotation:[0.0571f,0f,0f,0.9984f],scale:[0.9375f,1.1425f,0.9375f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.32617f,0.0497f],left_rotation:[-0.2457f,0f,0f,0.9693f],scale:[0.9375f,1.0751f,1.0049f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.51177f,0.0603f],left_rotation:[0.2886f,0f,0f,0.9575f],scale:[0.9375f,1.1002f,0.9798f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0303f,-0.29653f,0.0402f],left_rotation:[0.0582f,0f,0f,0.9983f],scale:[0.9375f,1.1425f,0.9375f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.36183f,0.4714f],left_rotation:[0.0571f,0f,0f,0.9984f],scale:[0.9375f,1.1425f,0.9375f],right_rotation:[0f,0f,0f,1f]}}
