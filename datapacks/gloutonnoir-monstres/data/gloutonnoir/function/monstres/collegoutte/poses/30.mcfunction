# Collegoutte, animation « idle », pose 5
scoreboard players set @s moteur.pose 31
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{translation:[-0.0108f,-0.69539f,0f],left_rotation:[0f,0f,0.0123f,0.9999f],scale:[1.0006f,1.0029f,1.0006f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{translation:[-0.0238f,-0.16369f,-0.0204f],left_rotation:[0.023f,0.0007f,0.0137f,0.9996f],scale:[0.9888f,1.024f,0.9889f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:16,transformation:{translation:[-0.0053f,-0.84179f,0.4619f],left_rotation:[0f,0f,0.0117f,0.9999f],scale:[1.0124f,0.9818f,1.0124f],right_rotation:[0f,0f,0f,1f]}}
