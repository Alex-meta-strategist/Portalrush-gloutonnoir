# Gluargantua, animation « avale », pose 21
scoreboard players set @s moteur.pose 22
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.1487f,-3.27238f,0.0919f],left_rotation:[-0.0346f,0.0617f,0.0504f,0.9962f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.4375f,-2.52478f,-1.533f],left_rotation:[0f,0f,0f,1f],scale:[1.1161f,1.1095f,1.1008f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.5084f,-3.36328f,-1.4524f],left_rotation:[-0.0484f,0.0688f,0.0384f,0.9957f],scale:[1.0217f,1.016f,1.0083f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.30508f,1.7557f],left_rotation:[0.0115f,0f,0f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.0051f,-2.28808f,1.205f],left_rotation:[-0.0213f,0.0947f,-0.1378f,0.9857f],scale:[1.0356f,1.0356f,1.0356f],right_rotation:[0f,0f,0f,1f]}}
