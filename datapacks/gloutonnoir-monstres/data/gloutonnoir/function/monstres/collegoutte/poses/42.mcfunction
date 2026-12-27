# Collegoutte, animation « pounce_air », pose 3
scoreboard players set @s moteur.pose 43
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.50827f,0.05f],left_rotation:[0.0499f,0f,0f,0.9988f],scale:[0.93f,1.155f,0.93f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.06773f,0.0582f],left_rotation:[-0.1081f,0f,0f,0.9941f],scale:[0.93f,1.1332f,0.9518f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.27643f,-0.0017f],left_rotation:[-0.1482f,0f,0f,0.989f],scale:[0.93f,1.1213f,0.9637f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0294f,-0.66707f,0.1868f],left_rotation:[0.225f,0f,0f,0.9744f],scale:[0.91f,1.2f,0.91f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.70167f,0.4597f],left_rotation:[0.0499f,0f,0f,0.9988f],scale:[1.0695f,1.3282f,1.0695f],right_rotation:[0f,0f,0f,1f]}}
function gloutonnoir:monstres/collegoutte/saut/air
