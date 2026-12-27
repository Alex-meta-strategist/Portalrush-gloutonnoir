# Gluargantua, animation « postillons », pose 6
scoreboard players set @s moteur.pose 190
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.11128f,1.9151f],left_rotation:[-0.276f,0f,0f,0.9612f],scale:[1.1707f,1.1708f,1.1708f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.80918f,1.5492f],left_rotation:[-0.2743f,0f,0f,0.9616f],scale:[1.1707f,1.1707f,1.1707f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.7932f,1.06772f,-0.4024f],left_rotation:[-0.5442f,-0.0242f,0.1262f,0.8291f],scale:[1.176f,1.176f,1.176f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.7932f,1.06772f,-0.4024f],left_rotation:[-0.5442f,0.0242f,-0.1262f,0.8291f],scale:[1.176f,1.176f,1.176f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
