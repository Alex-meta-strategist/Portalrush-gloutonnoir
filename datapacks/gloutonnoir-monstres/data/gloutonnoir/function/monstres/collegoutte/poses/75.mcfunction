# Collegoutte, animation « spawn », pose 4
scoreboard players set @s moteur.pose 76
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.16744f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.82f,1.5f,0.82f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.59266f,0.0273f],left_rotation:[0.3007f,0f,0f,0.9537f],scale:[0.82f,1.2763f,1.0437f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.70716f,0.1495f],left_rotation:[0.7185f,0f,0f,0.6955f],scale:[0.82f,0.8207f,1.4993f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0277f,-0.32374f,-0.0075f],left_rotation:[0f,0f,0f,1f],scale:[0.86f,1.42f,0.86f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.40364f,0.3924f],left_rotation:[0f,0f,0f,1f],scale:[0.86f,1.42f,0.86f],right_rotation:[0f,0f,0f,1f]}}
