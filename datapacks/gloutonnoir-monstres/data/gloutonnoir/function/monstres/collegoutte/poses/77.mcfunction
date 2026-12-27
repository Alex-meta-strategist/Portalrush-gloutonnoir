# Collegoutte, animation « spawn », pose 6
scoreboard players set @s moteur.pose 78
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.84812f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.24f,0.65f,1.24f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.51592f,-0.0211f],left_rotation:[0.0422f,0f,0f,0.9991f],scale:[1.24f,0.6542f,1.2358f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.39392f,0.0205f],left_rotation:[0.2037f,0f,0f,0.979f],scale:[1.24f,0.7439f,1.1461f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.04f,-0.89082f,-0.0108f],left_rotation:[0f,0f,0f,1f],scale:[1.24f,0.65f,1.24f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.92732f,0.5658f],left_rotation:[0f,0f,0f,1f],scale:[1.24f,0.65f,1.24f],right_rotation:[0f,0f,0f,1f]}}
