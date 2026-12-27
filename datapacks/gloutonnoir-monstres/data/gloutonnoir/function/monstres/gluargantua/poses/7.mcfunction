# Gluargantua, animation « avale », pose 7
scoreboard players set @s moteur.pose 8
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.0133f,-2.42572f,0.9736f],left_rotation:[0.3557f,-0.0628f,0.1045f,0.9266f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.0133f,-2.42572f,0.9736f],left_rotation:[0.3557f,0.0628f,-0.1045f,0.9266f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6696f,0.37938f,-0.7166f],left_rotation:[-0.6212f,-0.0205f,0.1275f,0.7729f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6696f,0.37938f,-0.7166f],left_rotation:[-0.6212f,0.0205f,-0.1275f,0.7729f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
