# Collegoutte, animation « pounce_land », pose 1
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.95539f,0.0004f],left_rotation:[0.001f,0f,0f,1f],scale:[1.6f,0.4f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.75099f,0.0276f],left_rotation:[0.2164f,0f,0f,0.9763f],scale:[1.6f,0.6124f,1.3876f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.71489f,0.2434f],left_rotation:[0.6884f,0f,0f,0.7254f],scale:[1.6f,1.5964f,0.4036f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0516f,-0.98169f,-0.0137f],left_rotation:[0.001f,0f,0f,1f],scale:[1.6f,0.4f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.00569f,0.7303f],left_rotation:[0.001f,0f,0f,1f],scale:[1.6f,0.4f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
