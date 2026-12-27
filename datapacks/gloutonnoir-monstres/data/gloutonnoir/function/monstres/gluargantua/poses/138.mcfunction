# Gluargantua, animation « idle », pose 30
scoreboard players set @s moteur.pose 139
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.4815f,-3.2054f,-1.5123f],left_rotation:[0.0276f,-0.1008f,-0.0457f,0.9935f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.6656f,-3.0844f,-2.7745f],left_rotation:[0.0427f,0.068f,-0.0325f,0.9962f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0466f,-2.2304f,1.0893f],left_rotation:[-0.0676f,-0.0525f,-0.0037f,0.9963f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
