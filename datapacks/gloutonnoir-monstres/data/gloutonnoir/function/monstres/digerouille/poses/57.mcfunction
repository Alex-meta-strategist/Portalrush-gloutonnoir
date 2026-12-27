# Digérouille, animation « swing », pose 5
scoreboard players set @s moteur.pose 58
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.0135f,-0.73082f,-0.6653f],left_rotation:[-0.1973f,-0.1603f,-0.7913f,0.5561f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.3065f,-0.38692f,-0.2629f],left_rotation:[-0.0978f,-0.2952f,-0.7514f,0.5819f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.0649f,-1.34382f,0.6031f],left_rotation:[-0.4709f,-0.4261f,-0.4887f,0.5982f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
