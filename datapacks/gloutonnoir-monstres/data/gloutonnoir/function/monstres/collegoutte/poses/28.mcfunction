# Collegoutte, animation « idle », pose 3
scoreboard players set @s moteur.pose 29
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{translation:[-0.0347f,-0.74361f,-0.016f],left_rotation:[-0.0654f,-0.0014f,0.029f,0.9974f],scale:[1.0025f,1.0009f,1.0025f],right_rotation:[0f,0f,0f,1f]}}
