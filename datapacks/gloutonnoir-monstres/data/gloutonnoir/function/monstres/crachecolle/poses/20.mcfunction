# Crachecolle, animation « crache », pose 6
scoreboard players set @s moteur.pose 21
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1875f,0.04171f,0.0002f],left_rotation:[-0.2791f,0f,0f,0.9602f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.1875f,0.04171f,0.0002f],left_rotation:[-0.2791f,0f,0f,0.9602f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
