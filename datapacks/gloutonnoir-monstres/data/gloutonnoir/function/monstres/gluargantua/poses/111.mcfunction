# Gluargantua, animation « idle », pose 3
scoreboard players set @s moteur.pose 112
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.1365f,-2.94267f,1.1045f],left_rotation:[0.2549f,-0.1804f,0.0594f,0.9481f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.9435f,-2.89877f,1.3667f],left_rotation:[0.3266f,0.0377f,-0.0248f,0.9441f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
