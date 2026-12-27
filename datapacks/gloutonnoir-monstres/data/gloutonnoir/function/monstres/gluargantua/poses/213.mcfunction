# Gluargantua, animation « postillons », pose 30
scoreboard players set @s moteur.pose 214
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.1431f,-3.22414f,0.0609f],left_rotation:[0f,0f,0.0498f,0.9988f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.5104f,-3.39164f,-1.4522f],left_rotation:[-0.0356f,0.0977f,0.0526f,0.9932f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.701f,-3.06704f,-2.7218f],left_rotation:[-0.0478f,-0.0629f,0.0276f,0.9965f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.3583f,-3.23804f,-4.2716f],left_rotation:[-0.0497f,-0.0614f,-0.0031f,0.9969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
