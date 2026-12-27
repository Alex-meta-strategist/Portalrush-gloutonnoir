# Crachecolle, animation « idle », pose 11
scoreboard players set @s moteur.pose 63
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.061f,-0.16187f,-0.1608f],left_rotation:[0.0144f,-0.0011f,-0.0745f,0.9971f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
