# Collegoutte, animation « walk », pose 7
scoreboard players set @s moteur.pose 89
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.69611f,0.0121f],left_rotation:[0.014f,0f,0f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.18801f,-0.0048f],left_rotation:[-0.019f,0f,0f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.00951f,0.0357f],left_rotation:[0.2844f,0f,0f,0.9587f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0323f,-0.76151f,0.0016f],left_rotation:[0.014f,0f,0f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.87441f,0.4636f],left_rotation:[0.014f,0f,0f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
