# Collegoutte, animation « bisou », pose 7
scoreboard players set @s moteur.pose 8
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.76842f,0.2898f],left_rotation:[0.0537f,0f,0f,0.9986f],scale:[1.09f,0.84f,1.09f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.34902f,0.3715f],left_rotation:[0.3515f,0f,0f,0.9362f],scale:[1.09f,0.9222f,1.0078f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.22272f,0.4967f],left_rotation:[0.3811f,0f,0f,0.9245f],scale:[1.09f,0.9375f,0.9925f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0352f,-0.82222f,0.2744f],left_rotation:[0.0537f,0f,0f,0.9986f],scale:[1.09f,0.84f,1.09f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.92352f,0.7732f],left_rotation:[0.0537f,0f,0f,0.9986f],scale:[1.09f,0.84f,1.09f],right_rotation:[0f,0f,0f,1f]}}
