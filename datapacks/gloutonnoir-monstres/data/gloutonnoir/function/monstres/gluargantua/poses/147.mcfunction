# Gluargantua, animation « morsure », pose 6
scoreboard players set @s moteur.pose 148
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1054f,-2.18301f,1.2338f],left_rotation:[-0.2761f,-0.1094f,0.0536f,0.9534f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.1054f,-2.18301f,1.2338f],left_rotation:[-0.2761f,0.1094f,-0.0536f,0.9534f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.03421f,0.9505f],left_rotation:[-0.049f,0f,0f,0.9988f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6636f,0.64029f,-1.0669f],left_rotation:[-0.5927f,-0.0184f,0.1173f,0.7966f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6636f,0.64029f,-1.0669f],left_rotation:[-0.5927f,0.0184f,-0.1173f,0.7966f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
