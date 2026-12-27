# Collegoutte, animation « run », pose 4
scoreboard players set @s moteur.pose 69
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.24671f,-0.0387f],left_rotation:[-0.042f,0f,0f,0.9991f],scale:[0.975f,1.06f,0.975f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.29509f,-0.0776f],left_rotation:[0.1233f,0f,0f,0.9924f],scale:[0.975f,1.051f,0.984f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.50029f,-0.0849f],left_rotation:[-0.0335f,0f,0f,0.9994f],scale:[0.975f,1.06f,0.975f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0315f,-0.25491f,-0.0625f],left_rotation:[-0.192f,0f,0f,0.9814f],scale:[0.975f,1.0525f,0.9825f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.35971f,0.4173f],left_rotation:[-0.042f,0f,0f,0.9991f],scale:[0.975f,1.06f,0.975f],right_rotation:[0f,0f,0f,1f]}}
