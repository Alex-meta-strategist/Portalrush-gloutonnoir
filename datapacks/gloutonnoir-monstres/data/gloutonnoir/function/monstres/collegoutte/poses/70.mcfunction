# Collegoutte, animation « run », pose 6
scoreboard players set @s moteur.pose 71
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.82659f,-0.0075f],left_rotation:[-0.0123f,0f,0f,0.9999f],scale:[1.2f,0.7f,1.2f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.46799f,-0.0202f],left_rotation:[0.101f,0f,0f,0.9949f],scale:[1.2f,0.7253f,1.1747f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.33379f,0.0215f],left_rotation:[0.156f,0f,0f,0.9878f],scale:[1.2f,0.7549f,1.1451f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0387f,-0.91619f,0.0048f],left_rotation:[0.1384f,0f,0f,0.9904f],scale:[1.2f,0.7443f,1.1557f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.91269f,0.5423f],left_rotation:[-0.0123f,0f,0f,0.9999f],scale:[1.2f,0.7f,1.2f],right_rotation:[0f,0f,0f,1f]}}
