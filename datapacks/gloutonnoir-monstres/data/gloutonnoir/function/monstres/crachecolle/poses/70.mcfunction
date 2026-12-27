# Crachecolle, animation « walk », pose 6
scoreboard players set @s moteur.pose 71
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.014f,-1.28679f,-0.9924f],left_rotation:[0.0232f,0.0255f,-0.0006f,0.9994f],scale:[1.0226f,0.997f,0.9432f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.1642f,0.02171f,0.727f],left_rotation:[-0.0701f,-0.0029f,0.0309f,0.9971f],scale:[1.0228f,0.9962f,0.9439f],right_rotation:[0f,0f,0f,1f]}}
