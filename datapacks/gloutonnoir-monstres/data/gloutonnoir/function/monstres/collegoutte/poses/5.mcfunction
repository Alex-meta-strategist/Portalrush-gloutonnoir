# Collegoutte, animation « bisou », pose 5
scoreboard players set @s moteur.pose 6
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.73254f,-0.0092f],left_rotation:[-0.0116f,0f,0f,0.9999f],scale:[1.18f,0.79f,1.22f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.35704f,-0.1085f],left_rotation:[-0.3118f,0f,0f,0.9502f],scale:[1.18f,0.9315f,1.0785f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.26484f,-0.2943f],left_rotation:[-0.4566f,0f,0f,0.8897f],scale:[1.18f,1.0643f,0.9457f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0381f,-0.78454f,-0.0187f],left_rotation:[-0.0116f,0f,0f,0.9999f],scale:[1.18f,0.79f,1.22f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.81924f,0.5512f],left_rotation:[-0.0116f,0f,0f,0.9999f],scale:[1.2626f,0.8453f,1.3054f],right_rotation:[0f,0f,0f,1f]}}
