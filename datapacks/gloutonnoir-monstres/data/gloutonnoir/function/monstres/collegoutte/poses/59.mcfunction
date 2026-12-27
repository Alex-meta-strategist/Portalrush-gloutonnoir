# Collegoutte, animation « pounce_prepare », pose 1
scoreboard players set @s moteur.pose 60
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.8822f,-0.0006f],left_rotation:[-0.0013f,0f,0f,1f],scale:[1.34f,0.57f,1.34f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.5971f,-0.0647f],left_rotation:[-0.1252f,0f,0f,0.9921f],scale:[1.34f,0.6166f,1.2934f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.4989f,-0.0301f],left_rotation:[0.2931f,0f,0f,0.9561f],scale:[1.34f,0.8136f,1.0964f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0432f,-0.9196f,-0.0123f],left_rotation:[-0.0013f,0f,0f,1f],scale:[1.34f,0.57f,1.34f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.9501f,0.6109f],left_rotation:[-0.0013f,0f,0f,1f],scale:[1.34f,0.57f,1.34f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
