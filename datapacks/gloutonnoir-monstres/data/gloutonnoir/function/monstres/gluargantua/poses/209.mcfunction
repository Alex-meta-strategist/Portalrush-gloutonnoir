# Gluargantua, animation « postillons », pose 26
scoreboard players set @s moteur.pose 210
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1423f,-3.20838f,0.0113f],left_rotation:[0.0113f,-0.02f,0.045f,0.9987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.5117f,-3.38778f,-1.455f],left_rotation:[-0.0268f,0.1019f,0.0535f,0.993f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.6993f,-3.07988f,-2.7229f],left_rotation:[-0.0432f,-0.0446f,0.0362f,0.9974f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3586f,-3.23668f,-4.2672f],left_rotation:[-0.0514f,-0.078f,0.0064f,0.9956f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.7827f,0.43582f,2.3129f],left_rotation:[0.0496f,-0.0092f,0.1826f,0.9819f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.7827f,0.43582f,2.3129f],left_rotation:[0.0496f,0.0092f,-0.1826f,0.9819f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
