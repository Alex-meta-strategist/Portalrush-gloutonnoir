# Collegoutte, animation « bisou », pose 1
scoreboard players set @s moteur.pose 2
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.82828f,-0.2332f],left_rotation:[-0.0844f,0f,0f,0.9964f],scale:[1.1925f,0.7075f,1.1925f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.47038f,-0.2923f],left_rotation:[0.0543f,0f,0f,0.9985f],scale:[1.1925f,0.7439f,1.1561f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.36898f,-0.1657f],left_rotation:[0.5608f,0f,0f,0.828f],scale:[1.1925f,1.1712f,0.7288f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0385f,-0.87578f,-0.2357f],left_rotation:[-0.0844f,0f,0f,0.9964f],scale:[1.1925f,0.7075f,1.1925f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.82178f,0.3176f],left_rotation:[-0.0844f,0f,0f,0.9964f],scale:[1.1925f,0.7075f,1.1925f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
