# Gluargantua, animation « idle », pose 17
scoreboard players set @s moteur.pose 126
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[0.25f,-2.76243f,-5.8706f],left_rotation:[-0.017f,0f,0f,0.9999f],scale:[0.9878f,1.0183f,0.9817f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.0633f,-2.15583f,1.0408f],left_rotation:[-0.0952f,0.0752f,0.0072f,0.9926f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.4507f,-1.25983f,2.4111f],left_rotation:[0.0055f,0.1298f,0.006f,0.9915f],scale:[1.0091f,1.0649f,1f],right_rotation:[0f,0f,0f,1f]}}
