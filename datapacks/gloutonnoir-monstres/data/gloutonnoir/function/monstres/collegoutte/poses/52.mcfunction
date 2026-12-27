# Collegoutte, animation « pounce_land », pose 3
scoreboard players set @s moteur.pose 53
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.46277f,0.0008f],left_rotation:[0.0007f,0f,0f,1f],scale:[0.89f,1.25f,0.89f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.13493f,-0.0644f],left_rotation:[-0.3f,0f,0f,0.9539f],scale:[0.89f,1.1316f,1.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.28773f,-0.198f],left_rotation:[-0.4455f,0f,0f,0.8953f],scale:[0.89f,1.0204f,1.1196f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0287f,-0.54477f,-0.0071f],left_rotation:[0.0007f,0f,0f,1f],scale:[0.89f,1.25f,0.89f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.61567f,0.4066f],left_rotation:[0.0007f,0f,0f,1f],scale:[0.89f,1.25f,0.89f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
