# Collegoutte, animation « run », pose 7
scoreboard players set @s moteur.pose 66
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.70268f,-0.0436f],left_rotation:[-0.0508f,0f,0f,0.9987f],scale:[1.01f,0.99f,1.01f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.19768f,-0.0756f],left_rotation:[0.1781f,0f,0f,0.984f],scale:[1.01f,0.9939f,1.0061f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.04418f,0.0271f],left_rotation:[0.4374f,0f,0f,0.8993f],scale:[1.01f,1.0043f,0.9957f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0326f,-0.82828f,-0.0223f],left_rotation:[0.1002f,0f,0f,0.995f],scale:[1.01f,0.9918f,1.0082f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.75588f,0.425f],left_rotation:[-0.0508f,0f,0f,0.9987f],scale:[1.01f,0.99f,1.01f],right_rotation:[0f,0f,0f,1f]}}
