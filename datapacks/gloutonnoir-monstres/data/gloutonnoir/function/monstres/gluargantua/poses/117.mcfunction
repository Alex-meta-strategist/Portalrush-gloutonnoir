# Gluargantua, animation « idle », pose 9
scoreboard players set @s moteur.pose 118
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.0874f,-0.29711f,1.6681f],left_rotation:[0.0145f,0.1007f,0.0343f,0.9942f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[1.4387f,-1.47911f,2.5013f],left_rotation:[0.0152f,0.0697f,0.0361f,0.9968f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
