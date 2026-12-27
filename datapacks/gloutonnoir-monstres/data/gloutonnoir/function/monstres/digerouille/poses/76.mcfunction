# Digérouille, animation « walk », pose 7
scoreboard players set @s moteur.pose 77
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.5541f,-1.53793f,-0.0096f],left_rotation:[-0.0026f,-0.0144f,-0.0388f,0.9991f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.4183f,-1.34583f,0.665f],left_rotation:[-0.4661f,-0.1074f,0.0562f,0.8764f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1804f,-1.64843f,0.0849f],left_rotation:[-0.2656f,0.0038f,0.025f,0.9638f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.1611f,-1.96183f,0.2187f],left_rotation:[0.1122f,0.0295f,-0.006f,0.9932f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0217f,-1.65163f,0.3175f],left_rotation:[-0.1988f,0.0146f,-0.0111f,0.9799f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
