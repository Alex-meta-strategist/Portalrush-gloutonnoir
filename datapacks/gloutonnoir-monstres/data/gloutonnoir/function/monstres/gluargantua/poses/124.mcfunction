# Gluargantua, animation « idle », pose 16
scoreboard players set @s moteur.pose 125
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{translation:[0f,-2.52784f,0.0709f],left_rotation:[0.0188f,0f,0f,0.9998f],scale:[1.0429f,1.0722f,1.0282f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{translation:[-0.5013f,-3.31794f,-1.413f],left_rotation:[-0.0394f,0.0035f,0.0021f,0.9992f],scale:[0.9993f,1.0021f,0.9979f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.0837f,-2.69634f,0.9041f],left_rotation:[0.4484f,0.1641f,-0.1069f,0.8721f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3217f,-1.63684f,1.8298f],left_rotation:[0.0666f,0.1379f,0.0014f,0.9882f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.5335f,-1.54244f,2.8826f],left_rotation:[0.0088f,0.1862f,0.0156f,0.9823f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
