# Collegoutte, animation « pounce_land », pose 2
scoreboard players set @s moteur.pose 52
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.74958f,0.0006f],left_rotation:[0.0009f,0f,0f,1f],scale:[1.3033f,0.7567f,1.3033f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.38768f,-0.0955f],left_rotation:[-0.2998f,0f,0f,0.954f],scale:[1.3033f,0.9365f,1.1235f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.26468f,-0.1101f],left_rotation:[0.2343f,0f,0f,0.9722f],scale:[1.3033f,0.8693f,1.1907f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0421f,-0.79918f,-0.0109f],left_rotation:[0.0009f,0f,0f,1f],scale:[1.3033f,0.7567f,1.3033f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.84288f,0.5951f],left_rotation:[0.0009f,0f,0f,1f],scale:[1.3033f,0.7567f,1.3033f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
