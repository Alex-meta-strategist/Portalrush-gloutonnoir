# Gluargantua, animation « idle », pose 24
scoreboard players set @s moteur.pose 133
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.9698f,-2.69546f,1.2591f],left_rotation:[0.4297f,-0.0526f,0.0506f,0.9f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.084f,-1.55016f,1.9634f],left_rotation:[-0.012f,-0.042f,-0.0351f,0.9984f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-0.7487f,0.76294f,1.3531f],left_rotation:[-0.158f,-0.1313f,0.1144f,0.972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
