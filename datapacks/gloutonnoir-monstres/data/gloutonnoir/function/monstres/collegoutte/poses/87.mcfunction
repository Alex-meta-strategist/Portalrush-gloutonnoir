# Collegoutte, animation « walk », pose 6
scoreboard players set @s moteur.pose 88
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.43432f,-0.0273f],left_rotation:[-0.029f,0f,0f,0.9996f],scale:[0.96f,1.082f,0.96f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.11778f,-0.0373f],left_rotation:[0.2189f,0f,0f,0.9758f],scale:[0.96f,1.054f,0.988f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.29608f,0.0531f],left_rotation:[0.3654f,0f,0f,0.9309f],scale:[0.96f,1.0185f,1.0235f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.031f,-0.45402f,-0.0472f],left_rotation:[-0.1495f,0f,0f,0.9888f],scale:[0.96f,1.075f,0.967f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.57362f,0.4196f],left_rotation:[-0.029f,0f,0f,0.9996f],scale:[0.96f,1.082f,0.96f],right_rotation:[0f,0f,0f,1f]}}
