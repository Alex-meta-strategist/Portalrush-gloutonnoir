# Gluargantua, animation « idle », pose 15
scoreboard players set @s moteur.pose 124
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-0.365f,-3.31685f,-4.3189f],left_rotation:[0.0169f,0.0822f,-0.053f,0.9951f],scale:[0.9969f,1.006f,0.994f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.2109f,-0.25515f,1.5961f],left_rotation:[0.0096f,0.1392f,0.0152f,0.9901f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
