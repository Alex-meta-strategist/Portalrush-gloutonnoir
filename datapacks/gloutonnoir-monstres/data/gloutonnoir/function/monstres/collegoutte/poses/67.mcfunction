# Collegoutte, animation « run », pose 3
scoreboard players set @s moteur.pose 68
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.12722f,0.0067f],left_rotation:[0.0075f,0f,0f,1f],scale:[0.995f,1.015f,0.995f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.35908f,-0.0599f],left_rotation:[-0.2935f,0f,0f,0.956f],scale:[0.995f,1.0084f,1.0016f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.52418f,-0.0687f],left_rotation:[0.2408f,0f,0f,0.9706f],scale:[0.995f,1.0109f,0.9991f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0321f,-0.13272f,-0.0184f],left_rotation:[-0.1431f,0f,0f,0.9897f],scale:[0.995f,1.0132f,0.9968f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.23702f,0.459f],left_rotation:[0.0075f,0f,0f,1f],scale:[0.995f,1.015f,0.995f],right_rotation:[0f,0f,0f,1f]}}
