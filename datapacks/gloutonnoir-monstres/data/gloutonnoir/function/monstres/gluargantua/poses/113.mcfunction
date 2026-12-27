# Gluargantua, animation « idle », pose 5
scoreboard players set @s moteur.pose 114
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{translation:[-0.0063f,-1.32315f,2.562f],left_rotation:[0.0114f,0.0087f,0.0344f,0.9993f],scale:[1.0003f,1.0117f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-1.1954f,-1.65855f,2.7514f],left_rotation:[0.0113f,-0.0006f,0.0329f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
