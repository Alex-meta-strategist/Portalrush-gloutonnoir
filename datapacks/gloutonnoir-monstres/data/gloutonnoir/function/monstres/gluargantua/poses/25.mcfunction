# Gluargantua, animation « avale », pose 25
scoreboard players set @s moteur.pose 26
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1577f,-3.29704f,0.1128f],left_rotation:[-0.0553f,0.1039f,0.0305f,0.9926f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-2.21874f,1.0487f],left_rotation:[-0.0853f,0f,0f,0.9964f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.31204f,1.7423f],left_rotation:[0.0069f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7774f,0.64186f,1.9797f],left_rotation:[0.0646f,0.0039f,0.1782f,0.9819f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7774f,0.64186f,1.9797f],left_rotation:[0.0646f,-0.0039f,-0.1782f,0.9819f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0078f,-2.24234f,1.1243f],left_rotation:[-0.0435f,-0.0171f,-0.1395f,0.9891f],scale:[0.936f,0.936f,0.936f],right_rotation:[0f,0f,0f,1f]}}
