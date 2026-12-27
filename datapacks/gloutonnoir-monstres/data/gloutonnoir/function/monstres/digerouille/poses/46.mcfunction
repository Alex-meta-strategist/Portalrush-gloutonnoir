# Digérouille, animation « idle », pose 8
scoreboard players set @s moteur.pose 47
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.5064f,-1.43603f,0.2949f],left_rotation:[-0.2815f,0.0342f,-0.0271f,0.9586f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.5247f,-1.32563f,0.382f],left_rotation:[-0.3113f,-0.0292f,0.0902f,0.9456f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
