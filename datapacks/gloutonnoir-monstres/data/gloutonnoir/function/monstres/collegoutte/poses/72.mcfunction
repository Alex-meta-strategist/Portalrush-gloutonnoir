# Collegoutte, animation « spawn », pose 1
scoreboard players set @s moteur.pose 73
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.21967f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.785f,1.415f,0.785f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,0.49743f,0.0261f],left_rotation:[0.3007f,0f,0f,0.9537f],scale:[0.785f,1.2077f,0.9923f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,0.59113f,0.1429f],left_rotation:[0.749f,0f,0f,0.6626f],scale:[0.785f,0.7944f,1.4056f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0253f,-0.31247f,-0.0069f],left_rotation:[0f,0f,0f,1f],scale:[0.785f,1.415f,0.785f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.39207f,0.3582f],left_rotation:[0f,0f,0f,1f],scale:[0.785f,1.415f,0.785f],right_rotation:[0f,0f,0f,1f]}}
