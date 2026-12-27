# Crachecolle, animation « crache », pose 8
scoreboard players set @s moteur.pose 23
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0541f,-0.10957f,-0.1946f],left_rotation:[-0.0457f,0.0028f,-0.061f,0.9971f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
