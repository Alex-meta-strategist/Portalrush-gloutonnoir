# Gluargantua, animation « idle », pose 19
scoreboard players set @s moteur.pose 128
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.0882f,-2.68741f,0.9264f],left_rotation:[0.4316f,0.1675f,-0.1072f,0.8799f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.2121f,-0.22131f,1.5884f],left_rotation:[-0.0026f,0.1064f,-0.0071f,0.9943f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.6063f,-1.46691f,2.8726f],left_rotation:[0.0022f,0.1666f,-0.0026f,0.986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
