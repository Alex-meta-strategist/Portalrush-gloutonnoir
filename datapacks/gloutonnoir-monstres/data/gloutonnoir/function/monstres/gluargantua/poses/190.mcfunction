# Gluargantua, animation « postillons », pose 7
scoreboard players set @s moteur.pose 191
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.8399f,1.12453f,-0.3512f],left_rotation:[-0.4883f,-0.0035f,0.1491f,0.8599f],scale:[1.1707f,1.1707f,1.1707f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.8399f,1.12453f,-0.3512f],left_rotation:[-0.4883f,0.0035f,-0.1491f,0.8599f],scale:[1.1707f,1.1707f,1.1707f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
