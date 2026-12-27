# Gluargantua, animation « idle », pose 28
scoreboard players set @s moteur.pose 137
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.4375f,-2.55752f,-1.5452f],left_rotation:[-0.0023f,0f,0f,1f],scale:[1.0921f,1.0921f,1.0921f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{translation:[-0.5f,-2.77132f,-4.5566f],left_rotation:[-0.0189f,0f,0f,0.9998f],scale:[0.99f,1.02f,0.98f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.9928f,-2.72002f,1.1811f],left_rotation:[0.4801f,0.0729f,-0.0629f,0.8719f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-1.5439f,-1.37792f,2.4334f],left_rotation:[-0.0154f,-0.0901f,-0.0356f,0.9952f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
