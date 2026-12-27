# Crachecolle, animation « claque », pose 5
scoreboard players set @s moteur.pose 6
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1875f,-0.01704f,-0.4052f],left_rotation:[-0.4994f,0f,0f,0.8664f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1875f,-0.01704f,-0.4052f],left_rotation:[-0.4994f,0f,0f,0.8664f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
