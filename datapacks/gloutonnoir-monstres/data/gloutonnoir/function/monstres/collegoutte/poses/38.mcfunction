# Collegoutte, animation « idle », pose 13
scoreboard players set @s moteur.pose 39
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0017f,-0.18811f,-0.0285f],left_rotation:[-0.019f,0.0025f,0.0083f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
