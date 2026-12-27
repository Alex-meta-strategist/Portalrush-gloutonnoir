# Gluargantua, animation « morsure », pose 5
scoreboard players set @s moteur.pose 147
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,0.12038f,-0.2376f],left_rotation:[-0.3396f,0f,0f,0.9406f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.21392f,1.1841f],left_rotation:[-0.3321f,0f,0f,0.9433f],scale:[1.0475f,1.3225f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.9251f,-0.22112f,1.2876f],left_rotation:[-0.3288f,0.2358f,-0.0847f,0.9105f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.9251f,-0.22112f,1.2876f],left_rotation:[-0.3288f,-0.2358f,0.0847f,0.9105f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6193f,0.62638f,-0.9607f],left_rotation:[-0.6592f,-0.054f,0.0928f,0.7443f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6193f,0.62638f,-0.9607f],left_rotation:[-0.6592f,0.054f,-0.0928f,0.7443f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
