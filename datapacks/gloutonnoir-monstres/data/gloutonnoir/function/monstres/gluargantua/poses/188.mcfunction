# Gluargantua, animation « postillons », pose 5
scoreboard players set @s moteur.pose 189
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,0.32611f,0.4502f],left_rotation:[-0.276f,0f,0f,0.9612f],scale:[1.1707f,1.1708f,1.1708f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-1.352f,-0.24149f,2.2725f],left_rotation:[-0.276f,0.0014f,-0.0004f,0.9612f],scale:[1.1708f,1.1707f,1.1708f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[1.352f,-0.24149f,2.2725f],left_rotation:[-0.276f,-0.0014f,0.0004f,0.9612f],scale:[1.1708f,1.1707f,1.1708f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.8053f,1.11851f,-0.3256f],left_rotation:[-0.4904f,-0.0131f,0.1292f,0.8618f],scale:[1.1653f,1.1653f,1.1653f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.8053f,1.11851f,-0.3256f],left_rotation:[-0.4904f,0.0131f,-0.1292f,0.8618f],scale:[1.1653f,1.1653f,1.1653f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
