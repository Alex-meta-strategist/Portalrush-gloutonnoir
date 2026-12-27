# Collegoutte, animation « idle », pose 8
scoreboard players set @s moteur.pose 34
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{translation:[-0.0072f,-0.20776f,-0.0311f],left_rotation:[-0.0312f,0.0025f,0.0118f,0.9994f],scale:[1.01f,0.9801f,1.0099f],right_rotation:[0f,0f,0f,1f]}}
