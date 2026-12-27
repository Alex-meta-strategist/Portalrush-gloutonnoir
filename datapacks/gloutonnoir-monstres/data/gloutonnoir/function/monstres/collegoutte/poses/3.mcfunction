# Collegoutte, animation « bisou », pose 3
scoreboard players set @s moteur.pose 4
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.84126f,-0.2564f],left_rotation:[-0.0958f,0f,0f,0.9954f],scale:[1.215f,0.68f,1.215f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.53116f,-0.3976f],left_rotation:[-0.3293f,0f,0f,0.9442f],scale:[1.215f,0.7937f,1.1013f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.42026f,-0.4066f],left_rotation:[0.2041f,0f,0f,0.979f],scale:[1.215f,0.8521f,1.0429f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0392f,-0.88706f,-0.2583f],left_rotation:[-0.0958f,0f,0f,0.9954f],scale:[1.215f,0.68f,1.215f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.81686f,0.3036f],left_rotation:[-0.0958f,0f,0f,0.9954f],scale:[1.215f,0.68f,1.215f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
