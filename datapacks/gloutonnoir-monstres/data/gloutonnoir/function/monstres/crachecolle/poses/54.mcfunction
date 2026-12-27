# Crachecolle, animation « idle », pose 3
scoreboard players set @s moteur.pose 55
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.039f,-0.17025f,-0.1546f],left_rotation:[0.0263f,-0.0014f,-0.0532f,0.9982f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
