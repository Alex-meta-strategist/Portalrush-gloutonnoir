# Gluargantua, animation « idle », pose 22
scoreboard players set @s moteur.pose 131
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-0.6728f,-3.05108f,-2.7421f],left_rotation:[0.0323f,0.0142f,-0.0473f,0.9983f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-1.1189f,-1.36298f,2.7406f],left_rotation:[-0.0137f,0.0088f,-0.0315f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[1.2657f,-1.49288f,2.6609f],left_rotation:[-0.0137f,0.0168f,-0.0259f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
