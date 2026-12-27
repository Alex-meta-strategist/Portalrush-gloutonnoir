# Collegoutte, animation « pounce_land », pose 4
scoreboard players set @s moteur.pose 54
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.64236f,0.0005f],left_rotation:[0.0006f,0f,0f,1f],scale:[1.0167f,1.0033f,1.0167f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.13336f,-0.0311f],left_rotation:[-0.0355f,0f,0f,0.9994f],scale:[1.0167f,1.0034f,1.0166f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.04934f,-0.0985f],left_rotation:[-0.1914f,0f,0f,0.9815f],scale:[1.0167f,1.0052f,1.0148f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0355f,-0.82466f,-0.0093f],left_rotation:[0.0004f,0f,0f,1f],scale:[1.1f,0.83f,1.1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.87176f,0.5021f],left_rotation:[0.0004f,0f,0f,1f],scale:[1.1f,0.83f,1.1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
