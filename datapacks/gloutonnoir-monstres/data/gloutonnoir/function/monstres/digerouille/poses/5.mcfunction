# Digérouille, animation « attack », pose 5
scoreboard players set @s moteur.pose 6
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1397f,-1.00484f,-0.272f],left_rotation:[-0.0221f,-0.273f,0.0281f,0.9613f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4508f,-0.63604f,-0.3181f],left_rotation:[-0.9484f,-0.1421f,-0.249f,0.1356f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4795f,-0.17534f,-0.466f],left_rotation:[-0.896f,-0.0042f,-0.2867f,-0.339f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1854f,-0.36364f,-0.8598f],left_rotation:[-0.871f,0.0151f,-0.2864f,-0.3989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1256f,-0.94244f,0.6895f],left_rotation:[-0.6975f,-0.3402f,-0.0231f,0.6302f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.182f,-0.86204f,1.0434f],left_rotation:[-0.8421f,-0.3853f,-0.2306f,0.2987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
